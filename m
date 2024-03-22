From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahk_x11: init at 1.0.4
Date: Fri, 22 Mar 2024 22:10:56 +0000
Message-ID: <298173.rc1536270519@nixpkgs.nixlore.dev>
In-Reply-To: <298173.patch.12fae9cc4ddd@nixpkgs.nixlore.dev>
References: <298173@nixpkgs.nixlore.dev> <298173.patch.12fae9cc4ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298173#discussion_r1536270519
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +, at-spi2-atk
> +
> +, buildDevTarget ? false # the dev version prints debug info
> +} :
> +
> +let
> +  pname = "ahk_x11";
> +  version = "1.0.4-b76359f"; # 1.0.4 hasn't been released

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
```suggestion
  version = "1.0.3-unstable-2024-04-22";
```
