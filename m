From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-java-bin: init at 1.70.0
Date: Sun, 16 Feb 2025 22:31:12 +0000
Message-ID: <380567.c2661649723@nixpkgs.nixlore.dev>
In-Reply-To: <380567@nixpkgs.nixlore.dev>
References: <380567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380567#issuecomment-2661649723
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> patching script interpreter paths in /nix/store/vyi45rlqzdjmdc7jynhyplaxfx6lppyz-protoc-gen-grpc-java-bin-1.70.0
       > stripping (with command strip and flags -S) in  /nix/store/vyi45rlqzdjmdc7jynhyplaxfx6lppyz-protoc-gen-grpc-java-bin-1.70.0/bin
       > Traceback (most recent call last):
       >   File "/nix/store/5d3a1qax6crgyrciaqmji7nplz8k5d72-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 462, in <module>
       >     with open_elf(interpreter_path) as interpreter:
       >          ^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/d3alkzaq4a0yy8alnn0yamz62aim50qy-python3-3.12.8/lib/python3.12/contextlib.py", line 137, in __enter__
       >     return next(self.gen)
       >            ^^^^^^^^^^^^^^
       >   File "/nix/store/5d3a1qax6crgyrciaqmji7nplz8k5d72-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 30, in open_elf
       >     yield ELFFile(stream)
       >           ^^^^^^^^^^^^^^^
       >   File "/nix/store/z31sx1vkk6l89kri1dmzs6c37c1dv5mk-python3-3.12.8-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 84, in __init__
       >     self._identify_file()
       >   File "/nix/store/z31sx1vkk6l89kri1dmzs6c37c1dv5mk-python3-3.12.8-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 570, in _identify_file
       >     elf_assert(magic == b'\x7fELF', 'Magic number does not match')
       >   File "/nix/store/z31sx1vkk6l89kri1dmzs6c37c1dv5mk-python3-3.12.8-env/lib/python3.12/site-packages/elftools/common/utils.py", line 80, in elf_assert
       >     _assert_with_exception(cond, msg, ELFError)
       >   File "/nix/store/z31sx1vkk6l89kri1dmzs6c37c1dv5mk-python3-3.12.8-env/lib/python3.12/site-packages/elftools/common/utils.py", line 143, in _assert_with_exception
       >     raise exception_type(msg)
```
