From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roblox-studio: init at 0.681.0.6810806
Date: Thu, 04 Jun 2026 18:58:56 +0000
Message-ID: <424118.rc3358217452@nixpkgs.nixlore.dev>
In-Reply-To: <424118.patch.a9445f54dc52@nixpkgs.nixlore.dev>
References: <424118@nixpkgs.nixlore.dev> <424118.patch.a9445f54dc52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424118#discussion_r3358217452
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roblox-studio/package.nix b/pkgs/by-name/ro/roblox-studio/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    }/version-cbe19a016a4e4b69-RobloxStudioApp.zip";
> +    hash =
> +      if (stdenvNoCC.hostPlatform.isAarch64) then
> +        "sha256-P66gu3cBf634N8TycQ26D1XRngJOsO1FdWR97+QzNhc="
> +      else
> +        "sha256-KtErAXWoFXiFdIiIe3mnxMj3fNPUPLGo+F8phlk4l20=";
> +    stripRoot = false;
> +  };

Could you use a archive.org to better help reproducibility?
