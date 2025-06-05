From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Thu, 05 Jun 2025 17:35:29 +0000
Message-ID: <413785.c2945414079@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#issuecomment-2945414079
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did 
> 
> ```
> 
> NIXPKGS_ALLOW_UNFREE=1 nix run github:Zaczero/nixpkgs/code-cursor-generic-package#code-cursor --impure
> 
> ```
> 
> 
> 
> it built, launched, I tooled around in it a bit, then closed. 
> 
> 
> 
> x86_64-linux. Briefly tested. 

Manually closed it? Or do you mean it crashed?
