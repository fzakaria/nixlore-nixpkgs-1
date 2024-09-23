From: "miraz12" <miraz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-satellite service fails to start
Date: Mon, 23 Sep 2024 10:03:53 +0000
Message-ID: <343921.c2367758764@nixpkgs.nixlore.dev>
In-Reply-To: <343921@nixpkgs.nixlore.dev>
References: <343921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343921#issuecomment-2367758764
X-GitHub-Login: miraz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/ld-linux-x86-64.so.2, BuildID[sha1]=97e0266da2544eb8b3ce9e607323ae7b162ab8b7, for GNU/Linux 3.10.0, not stripped
```
I cant manually run it with `/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12` though but perhaps that is expected?
```
bash: /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12: cannot execute binary file: Exec format error
```
