From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua386: init at 0.0.19
Date: Tue, 17 Oct 2023 23:03:08 +0000
Message-ID: <261475.rc1362905198@nixpkgs.nixlore.dev>
In-Reply-To: <261475.patch.0c0b23b1d0ce@nixpkgs.nixlore.dev>
References: <261475@nixpkgs.nixlore.dev> <261475.patch.0c0b23b1d0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261475#discussion_r1362905198
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ui/uiua386/package.nix b/pkgs/by-name/ui/uiua386/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.0.19";
> +
> +  src = fetchFromGitHub {
> +    owner = "uiua-lang";
> +    repo = "uiua";
> +    rev = finalAttrs.version;
> +    hash = "sha256-2DopXsYhEyD6JHEJgtiCGCzpcl/6nOQCDp0uHDCSEcs=";
> +  };

```suggestion
  inherit (uiua) src version;
```
