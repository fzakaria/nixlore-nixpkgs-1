From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden.webvault: 2024.1.0 -> 2024.1.1
Date: Wed, 17 Jan 2024 06:42:03 +0000
Message-ID: <281425.rc1454725031@nixpkgs.nixlore.dev>
In-Reply-To: <281425.patch.53250e9fe6f0@nixpkgs.nixlore.dev>
References: <281425@nixpkgs.nixlore.dev> <281425.patch.53250e9fe6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281425#discussion_r1454725031
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/webvault.nix b/pkgs/tools/security/vaultwarden/webvault.nix
> @@ -1,20 +1,34 @@
> [...]
> +      owner = "dani-garcia";
> +      repo = "bw_web_builds";
> +      rev = "v${version}";
> +      hash = "sha256-xtfpxcJLP0C4FdnO45gsaecOWJ/cKC++Abm7iatTH1Y=";
> +    };
> +
> +    patches = [
> +      #  Fix applying latest patch if patches is a symlink

```suggestion
      # Fix applying latest patch if patches is a symlink
```
