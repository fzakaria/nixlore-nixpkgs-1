From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerene-stacker: init at 2024-11-18-1210
Date: Tue, 19 May 2026 04:32:21 +0000
Message-ID: <361094.rc3263667533@nixpkgs.nixlore.dev>
In-Reply-To: <361094.patch.59cf249f688e@nixpkgs.nixlore.dev>
References: <361094@nixpkgs.nixlore.dev> <361094.patch.59cf249f688e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361094#discussion_r3263667533
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerene-stacker/package.nix b/pkgs/by-name/ze/zerene-stacker/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    };
> +  };
> +
> +  inherit (platforms.${stdenvNoCC.hostPlatform.system}) prefix hash;
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "zerene-stacker";
> +  version = "2024-11-18-1210";

version `2026-05-04-0750` is out

@pluiedev are you still interested on this?
