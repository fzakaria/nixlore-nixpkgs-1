From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vectorcode-nvim: init at 0.6.10
Date: Tue, 03 Jun 2025 00:09:10 +0000
Message-ID: <413395.c2932950797@nixpkgs.nixlore.dev>
In-Reply-To: <413395@nixpkgs.nixlore.dev>
References: <413395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413395#issuecomment-2932950797
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please also add
> 
> ```nix
>   passthru.updateScript = nix-update-script { };
> ```

This is built from the same monorepo as `vectorcode` and updates in sync with with the cli.
