From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Thu, 14 May 2026 09:07:40 +0000
Message-ID: <409878.rc3240285479@nixpkgs.nixlore.dev>
In-Reply-To: <409878.rc3237299629@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.rc3237299629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3240285479
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +  pname = "lasuite-drive";
> +  pyproject = true;
> +  inherit version src;
> +
> +  sourceRoot = "${finalAttrs.src.name}/src/backend";
> +
> +  patches = [
> +    # Support configuration throught environment variables for SECURE_*

As the fact that they don't allow SECURE_* env variables to be overridden is intended, I don't think that we can ever upstream this patch. I haven't tried to upstream it tho.
