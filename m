From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Mon, 13 Jan 2025 15:49:15 +0000
Message-ID: <370869.c2587491642@nixpkgs.nixlore.dev>
In-Reply-To: <370869@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#issuecomment-2587491642
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this hook also be avaliable in preConfig or some thing like this?
> 
> Here is some example:
> 
> https://github.com/NixOS/nixpkgs/blob/1a685a957c6b6c0f7fbf513765792481f00a7e45/pkgs/by-name/af/affine/package.nix#L109
> 
> https://github.com/NixOS/nixpkgs/blob/1a685a957c6b6c0f7fbf513765792481f00a7e45/pkgs/by-name/af/affine/package.nix#L156

It can actually be added to any phase hooks, so yeah.
