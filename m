From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayshot 1.3.0 -> 1.3.1
Date: Sat, 06 Apr 2024 09:11:36 +0000
Message-ID: <302017.rc1554553698@nixpkgs.nixlore.dev>
In-Reply-To: <302017.rc1554532619@nixpkgs.nixlore.dev>
References: <302017@nixpkgs.nixlore.dev> <302017.rc1554532619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302017#discussion_r1554553698
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wayshot/default.nix b/pkgs/tools/misc/wayshot/default.nix
> @@ -1,23 +1,28 @@
> [...]
> -    hash = "sha256-WN1qlV6vpIn0uNiE+rXeQTMscNYqkgFytVBc6gJzvyU=";
> +    hash = "sha256-nUpIN4WTePtFZTmKAjv0tgj4VTdZeXjoQX6am9+M3ig=";
>    };
>  
> -  cargoHash = "sha256-Hfgr+wWC5zUdHhFMwOBt57h2r94OpdJ1MQpckhYgKQQ=";
> +  cargoHash = "sha256-K7E4od+YGb9PgmIzWSQh+sIU8kaJviftNhFpUD9vOIc=";
> +
> +  # added due to faulty tests in latest version

> What about pull request to nixpkgs? Should just wait for the upstream developers' response to the issue or do something else?

No need to wait, just add a link to the issue in a comment, that explains why tests are disabled.
