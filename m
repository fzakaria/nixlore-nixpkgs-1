From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwalarmd: init at 0.1.0
Date: Thu, 30 May 2024 15:56:51 +0000
Message-ID: <315703.rc1621006741@nixpkgs.nixlore.dev>
In-Reply-To: <315703.rc1620727703@nixpkgs.nixlore.dev>
References: <315703@nixpkgs.nixlore.dev> <315703.rc1620727703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315703#discussion_r1621006741
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwalarmd/package.nix b/pkgs/by-name/pw/pwalarmd/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-xoC1PtDQjkvoWb9x8A43ITo6xyYOv9hxH2pxiZBBvKI=";
> +  };
> +
> +  cargoHash = "sha256-cRAFnmgvzWLFAjB7H1rU4FdxMwm0J6d76kdFPoXpPMw=";
> +
> +  meta = with lib; {

There are many PR that are trying to remove `with lib;` See https://github.com/NixOS/nixpkgs/issues/208242
