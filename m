From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Wed, 25 Oct 2023 20:22:48 +0000
Message-ID: <263214.rc1372285952@nixpkgs.nixlore.dev>
In-Reply-To: <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1372285952
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "libdicom";
> +  version = "1.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "ImagingDataCommons";
> +    repo = "libdicom";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-9n0Gp9+fmTM/shgWC8zpwt1pic9BrvDubOt7f+ZDMeE=";

can now be `hash = ` instead of `sha256 =`
