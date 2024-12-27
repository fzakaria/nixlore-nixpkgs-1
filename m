From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghost-cli: init at 1.26.1
Date: Fri, 27 Dec 2024 05:31:43 +0000
Message-ID: <366378.rc1898270021@nixpkgs.nixlore.dev>
In-Reply-To: <366378.patch.bdffc59fe2eb@nixpkgs.nixlore.dev>
References: <366378@nixpkgs.nixlore.dev> <366378.patch.bdffc59fe2eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366378#discussion_r1898270021
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghost-cli/package.nix b/pkgs/by-name/gh/ghost-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    yarnLock = finalAttrs.src + "/yarn.lock";
> +    hash = "sha256-No+Hkb2ivrCSd0S9L5QxZ8ReX9NANMRITKHFvjzRSuc=";
> +  };
> +
> +  nativeBuildInputs = [
> +    yarnConfigHook
> +    yarnInstallHook
> +    versionCheckHook

Put this under `nativeInstallCheckInputs`
