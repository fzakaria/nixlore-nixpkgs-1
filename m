From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Wed, 25 Oct 2023 19:31:32 +0000
Message-ID: <263214.rc1372239776@nixpkgs.nixlore.dev>
In-Reply-To: <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1372239776
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "libdicom";
> +  version = "1.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "ImagingDataCommons";
> +    repo = "libdicom";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "9n0Gp9+fmTM/shgWC8zpwt1pic9BrvDubOt7f+ZDMeE=";

```suggestion
    hash = "sha256-9n0Gp9+fmTM/shgWC8zpwt1pic9BrvDubOt7f+ZDMeE=";
```
