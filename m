From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.gruvbox: init at 0-unstable-2021-10-12
Date: Thu, 29 Feb 2024 23:13:08 +0000
Message-ID: <291191.rc1508297955@nixpkgs.nixlore.dev>
In-Reply-To: <291191.patch.52e7cbb72bb8@nixpkgs.nixlore.dev>
References: <291191@nixpkgs.nixlore.dev> <291191.patch.52e7cbb72bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291191#discussion_r1508297955
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/gruvbox.nix b/pkgs/shells/fish/plugins/gruvbox.nix
> @@ -0,0 +1,17 @@
> +{ lib , buildFishPlugin , fetchFromGitHub }:
> +buildFishPlugin {
> +  pname = "gruvbox";
> +  version = "unstable-2021-10-12";

```suggestion
  version = "0-unstable-2021-10-12";
```

recent policy is that versions must start with a digit.
