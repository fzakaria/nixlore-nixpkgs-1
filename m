From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 07 May 2024 06:49:30 +0000
Message-ID: <307833.rc1591897646@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1591897646
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    target_dir=$out/${python3.sitePackages}
> +    mkdir -p $(dirname $target_dir)
> +    # required for cmake to find the bindings, when included in other projects
> +    ln -s $out/python $target_dir
> +  '';
> +
> +  meta = {
> +    description = "Open standard for representing rich material and look-development content in computer graphics.";

```suggestion
    description = "Open standard for representing rich material and look-development content in computer graphics";
```
