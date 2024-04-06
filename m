From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayshot 1.3.0 -> 1.3.1
Date: Sat, 06 Apr 2024 06:52:01 +0000
Message-ID: <302017.rc1554537411@nixpkgs.nixlore.dev>
In-Reply-To: <302017.rc1554532619@nixpkgs.nixlore.dev>
References: <302017@nixpkgs.nixlore.dev> <302017.rc1554532619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302017#discussion_r1554537411
X-GitHub-Login: id3v1669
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

Did not find any report in source related to this issue. 
In developers makefile they do not run `cargo test`, just `cargo build`. So ignoring checks should not be an issue as they passed it to thier release version.
