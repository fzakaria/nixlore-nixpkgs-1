From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Fri, 22 Nov 2024 07:53:38 +0000
Message-ID: <303669.rc1853426997@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc1852926777@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc1852926777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1853426997
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,37 +1,138 @@
> [...]
> -      description = "OpenSteno Plover stenography software";
> -      maintainers = with maintainers; [ twey kovirobi ];
> -      license     = licenses.gpl2;
> -    };
> +        src = fetchFromGitHub {
> +          owner = "openstenoproject";
> +          repo = "plover_stroke";
> +          rev = version;

Done :+1:
