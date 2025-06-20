From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postfix-tlspol: init
Date: Fri, 20 Jun 2025 23:12:45 +0000
Message-ID: <415482.c2993085811@nixpkgs.nixlore.dev>
In-Reply-To: <415482@nixpkgs.nixlore.dev>
References: <415482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415482#issuecomment-2993085811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please show the output of
> 
> ```
> ls -al /run/postfix-tlspol/
> ```
> 
> The socket should be 0660 (g+rw) and the runtime dir 1755 (g+rx). The UMask (0117) only allows u+rw,g+rw for files created.

$ ls -lah /run/postfix-tlspol/tlspol.sock
srw-rw---- 1 postfix-tlspol postfix-tlspol 0 Jun 21 00:32 /run/postfix-tlspol/tlspol.sock
