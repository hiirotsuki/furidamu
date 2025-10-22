.code

PUBLIC __chkstk

__chkstk PROC
	push	rcx
	push	rax

	cmp		rax, 1000h
	lea		rcx, [rsp + 24]
	jb		chkstk_done

chkstk_loop:
	sub		rcx, 1000h
	test	dword ptr [rcx], 0
	sub		rax, 1000h
	cmp		rax, 1000h
	ja		chkstk_loop

chkstk_done:
	sub		rcx, rax
	test	dword ptr [rcx], 0
	pop		rax
	pop		rcx
	ret
__chkstk ENDP

END
