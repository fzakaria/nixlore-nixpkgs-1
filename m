From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ropgadget: 7.4 -> 7.5
Date: Fri, 04 Oct 2024 22:04:11 +0000
Message-ID: <346209.c2394728018@nixpkgs.nixlore.dev>
In-Reply-To: <346209@nixpkgs.nixlore.dev>
References: <346209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346209#issuecomment-2394728018
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary seems to be acting up
```
[nix-shell:~/.cache/nixpkgs-review/pr-346209]$ results/ropgadget/bin/ROPgadget --version
/nix/store/y2wmmp3pwap2f2c2hyvp0v3hj67fvsqi-python3.11-ropgadget-7.5/lib/python3.11/site-packages/ropgadget/updateAlert.py:30: SyntaxWarning: invalid escape sequence '\d'
  majorVersion = re.search("MAJOR_VERSION.+=.+(?P<value>[\d])", d).group("value")
/nix/store/y2wmmp3pwap2f2c2hyvp0v3hj67fvsqi-python3.11-ropgadget-7.5/lib/python3.11/site-packages/ropgadget/updateAlert.py:31: SyntaxWarning: invalid escape sequence '\d'
  minorVersion = re.search("MINOR_VERSION.+=.+(?P<value>[\d])", d).group("value")
/nix/store/y2wmmp3pwap2f2c2hyvp0v3hj67fvsqi-python3.11-ropgadget-7.5/lib/python3.11/site-packages/ropgadget/gadgets.py:277: SyntaxWarning: invalid escape sequence '\?'
  [b"\xd6\?[\x00-\x03]{1}[\x00\x20\x40\x60\x80\xa0\xc0\xe0]{1}", 4, 4]  # blr reg # noqa: W605 # FIXME: \?
/nix/store/y2wmmp3pwap2f2c2hyvp0v3hj67fvsqi-python3.11-ropgadget-7.5/lib/python3.11/site-packages/ropgadget/gadgets.py:282: SyntaxWarning: invalid escape sequence '\?'
  [b"[\x00\x20\x40\x60\x80\xa0\xc0\xe0]{1}[\x00-\x03]{1}\?\xd6", 4, 4]  # blr reg # noqa: W605 # FIXME: \?
/nix/store/y2wmmp3pwap2f2c2hyvp0v3hj67fvsqi-python3.11-ropgadget-7.5/lib/python3.11/site-packages/ropgadget/ropchain/arch/ropmakerx64.py:29: SyntaxWarning: invalid escape sequence '\['
  regex = re.search("mov .* ptr \[(?P<dst>([(rax)|(rbx)|(rcx)|(rdx)|(rsi)|(rdi)|(r9)|(r10)|(r11)|(r12)|(r13)|(r14)|(r15)]{3}))\], (?P<src>([(rax)|(rbx)|(rcx)|(rdx)|(rsi)|(rdi)|(r9)|(r10)|(r11)|(r12)|(r13)|(r14)|(r15)]{3}))$", f)
/nix/store/y2wmmp3pwap2f2c2hyvp0v3hj67fvsqi-python3.11-ropgadget-7.5/lib/python3.11/site-packages/ropgadget/ropchain/arch/ropmakerx86.py:29: SyntaxWarning: invalid escape sequence '\['
  regex = re.search("mov dword ptr \[(?P<dst>([(eax)|(ebx)|(ecx)|(edx)|(esi)|(edi)]{3}))\], (?P<src>([(eax)|(ebx)|(ecx)|(edx)|(esi)|(edi)]{3}))$", f)
Version:        ROPgadget v7.5
Author:         Jonathan Salwan
Author page:    https://twitter.com/JonathanSalwan
Project page:   http://shell-storm.org/project/ROPgadget/
```
