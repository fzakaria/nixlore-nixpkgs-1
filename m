From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: darwin-fix
Date: Thu, 29 Aug 2024 11:27:00 +0000
Message-ID: <338033.c2317375531@nixpkgs.nixlore.dev>
In-Reply-To: <338033@nixpkgs.nixlore.dev>
References: <338033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338033#issuecomment-2317375531
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>  nix run -L github:booxter/nixpkgs/fix-kitty-and-darwin-tests\#kitty 
> ```
> 
> worked for me, which is a combination of this PR and #338070 , however, at runtime kitty failed to select the correct font (which looks like a regression, since it works fine now):
> 
> ```
> [0.235] The font FiraCode Nerd Font was not found, falling back to Menlo
> ```

I don't think it's related to this PR 'cause it's just adding a font file to a folder, it does not change the behavior of kitty in any way.
