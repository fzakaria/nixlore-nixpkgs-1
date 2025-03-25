From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: init at 0.3.4
Date: Tue, 25 Mar 2025 06:45:13 +0000
Message-ID: <392965.rc2011427161@nixpkgs.nixlore.dev>
In-Reply-To: <392965.patch.972cbe56cbca@nixpkgs.nixlore.dev>
References: <392965@nixpkgs.nixlore.dev> <392965.patch.972cbe56cbca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392965#discussion_r2011427161
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krep/package.nix b/pkgs/by-name/kr/krep/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  installPhase = ''
> +    make install PREFIX=$out
> +  '';
> +
> +  meta = {
> +    description = "A blazingly fast string search utility designed for performance-critical applications. It implements multiple optimized search algorithms and leverages modern hardware capabilities to deliver maximum throughput";
> +    homepage = "https://github.com/davidesantangelo/krep";

```suggestion
    homepage = "https://github.com/davidesantangelo/krep";
    changelog = "https://github.com/davidesantangelo/krep/releases/tag/v${finalAttrs.version}";
```
