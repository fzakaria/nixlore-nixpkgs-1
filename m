From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sat, 19 Apr 2025 21:43:41 +0000
Message-ID: <400088.rc2051586235@nixpkgs.nixlore.dev>
In-Reply-To: <400088.patch.cb351d7849ad@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.patch.cb351d7849ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2051586235
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chasemapper/package.nix b/pkgs/by-name/ch/chasemapper/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    cp -r templates $out/bin/
> +    chmod +x $out/bin/chasemapper.py
> +  '';
> +
> +  meta = {
> +    description = "Browser-based HAB chase map";
> +    homepage = "https://github.com/projecthorus/chasemapper";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
