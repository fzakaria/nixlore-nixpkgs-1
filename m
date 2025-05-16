From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zathura: Doesn't open pdf files.
Date: Fri, 16 May 2025 19:04:01 +0000
Message-ID: <406988.c2887477395@nixpkgs.nixlore.dev>
In-Reply-To: <406988@nixpkgs.nixlore.dev>
References: <406988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406988#issuecomment-2887477395
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my system, but I get the exact same zathura (same store path).
```
[user@system:~]$ which zathura
run/current-system/sw/bin/zathura
[user@system:~]$ readlink /run/current-system/sw/bin/zathura
/nix/store/qf51mssq1xi87hl9adp7703dq30zn682-zathura-with-plugins-0.5.11/bin/zathura
```
