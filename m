From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laudanum: init at 1.0-unstable-2017-12-15
Date: Thu, 25 Apr 2024 06:07:09 +0000
Message-ID: <289374.rc1578917768@nixpkgs.nixlore.dev>
In-Reply-To: <289374.patch.f3d8eed045b1@nixpkgs.nixlore.dev>
References: <289374@nixpkgs.nixlore.dev> <289374.patch.f3d8eed045b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289374#discussion_r1578917768
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/laudanum/package.nix b/pkgs/by-name/la/laudanum/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A collection of injectable files, designed to be used in a pentest when SQL injection flaws are found and are in multiple languages for different environments";
> +    homepage = "https://github.com/junk13/laudanum";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.all;
> +    license = licenses.gpl1Plus;

```suggestion
    license = licenses.gpl2Plus;
```
