From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-css: migrate from nodePackages
Date: Thu, 24 Oct 2024 14:28:31 +0000
Message-ID: <323474.c2435456342@nixpkgs.nixlore.dev>
In-Reply-To: <323474@nixpkgs.nixlore.dev>
References: <323474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323474#issuecomment-2435456342
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin failure log:
> 
> ```
> Running phase: configurePhase
> no configure script, doing nothing
> Executing yarnConfigHook
> yarn config v1.22.22
> error Error: EEXIST: file already exists, mkdir '/nix/store/ha7f20d8g038gpzlmklcjgfgbblbg6fs-offline'
> info Visit https://yarnpkg.com/en/docs/cli/config for documentation about this command.
> ```

I don't know what's happening there, seems like a darwin-specific issue or something considering that it worked fine on linux. I can't test darwin errors as I only have a linux machine.
