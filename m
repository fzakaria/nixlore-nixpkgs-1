From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: enable cross-compilation
Date: Tue, 05 Mar 2024 18:19:00 +0000
Message-ID: <292608.c1979373332@nixpkgs.nixlore.dev>
In-Reply-To: <292608@nixpkgs.nixlore.dev>
References: <292608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292608#issuecomment-1979373332
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: builder for '/nix/store/ws7l12hv17i4197kh5wiq60v24bcz04z-hare-aarch64-unknown-linux-gnu-0.24.0.drv' failed with exit code 1;
>        last 10 log lines:
>        > LD      .bin/hare
>        > HARE    .bin/haredoc
>        > .bin/hare: line 1: can't open �!��!�!@��Ң�B�A���: no such file
>        > .bin/hare: line 2: can't open ���G: no such file
>        > .bin/hare: line 3: @���Ң��B�A��ҡ��!�: not found
>        > .bin/hare: line 3: can't open ��5�y��*q᧟�!S?q�T: no such file
>        > : no such filee 4: can't open ���
>        > .bin/hare: line 4: syntax error: unterminated quoted string
>        > make: *** [Makefile:58: .bin/haredoc] Error 2
>        > rm .harecache/dirs.s .harecache/hare_unparse.s .harecache/hare_lex.s .harecache/hash.s .harecache/strconv.s .harecache/path.s .harecache/unix.s .harecache/crypto_math.s .harecache/encoding_hex.s .harecache/getopt.s .harecache/fmt.s .harecache/strings.s .harecache/time_chrono.s .harecache/os_exec.s .harecache/sort_cmp.s .harecache/hare_parse.s .harecache/linux_vdso.s .harecache/time_date.s .harecache/errors.s .harecache/io.s .harecache/fs.s .harecache/cmd_hare_build.s .harecache/unix_signal.s .harecache/bufio.s .harecache/os.s .harecache/bytes.s .harecache/types_c.s .harecache/hare_ast.s .harecache/shlex.s .harecache/endian.s .harecache/crypto_sha256.s .harecache/memio.s .harecache/encoding_utf8.s .harecache/hare_module.s .harecache/time.s .harecache/math.s .harecache/cmd_hare.s .harecache/types.s .harecache/unix_tty.s .harecache/format_elf.s .harecache/ascii.s .harecache/linux.s .harecache/sort.s
> ```

Was this error log produced by the `nix-build -A pkgsCross.aarch64-multiplatform.hare`?
