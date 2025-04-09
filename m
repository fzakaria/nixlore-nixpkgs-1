From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sofa: init at 24.12.00
Date: Wed, 09 Apr 2025 08:47:34 +0000
Message-ID: <389547.rc2034816564@nixpkgs.nixlore.dev>
In-Reply-To: <389547.patch.e971bd884c87@nixpkgs.nixlore.dev>
References: <389547@nixpkgs.nixlore.dev> <389547.patch.e971bd884c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389547#discussion_r2034816564
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sofa/package.nix b/pkgs/by-name/so/sofa/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Include missing header for setw / setfill.
> +    # ref. https://github.com/sofa-framework/sofa/pull/5279
> +    # This was merged upstream and can be removed in next version
> +    (fetchpatch {
> +      url = "https://github.com/sofa-framework/sofa/pull/5279.patch";

```suggestion
      url = "https://github.com/sofa-framework/sofa/commit/700b6cdd94fe24a51b2a7014fb0fc83e6abe1fbc.patch";
```
Please, make use of a stable URL.
