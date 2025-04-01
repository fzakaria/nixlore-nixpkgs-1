From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emcee: init at 0.4.5
Date: Tue, 01 Apr 2025 21:14:09 +0000
Message-ID: <395075.rc2023686481@nixpkgs.nixlore.dev>
In-Reply-To: <395075.patch.3d7faf716eb2@nixpkgs.nixlore.dev>
References: <395075@nixpkgs.nixlore.dev> <395075.patch.3d7faf716eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395075#discussion_r2023686481
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emcee/package.nix b/pkgs/by-name/em/emcee/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "loopwork-ai";
> +    repo = "emcee";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-qiH9Om1ChuMpU3CFQkOdJj1uITSI7hojRtXkRF9GSC0=";
> +  };
> +
> +  vendorHash = "sha256-TU6Z06b+ZkiaK2ArNKIhHMwBludThpSo4RLZO/sirK4=";
> +

add versionCheckHook please. Otherwise LGTM.
