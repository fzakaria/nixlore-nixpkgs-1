From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Wed, 17 Apr 2024 17:18:44 +0000
Message-ID: <303758.rc1569193903@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1569193903
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    mkdir -p $out/etc/systemd/system/multi-user.target.wants
> +    ln -s $out/lib/systemd/system/gvmd.service $out/etc/systemd/system/multi-user.target.wants/gvmd.service
> +  '';
> +
> +  meta = with lib; {
> +    description = "Greenbone Vulnerability Manager - The database backend for the Greenbone Community Edition";
> +    homepage = "https://github.com/greenbone/gvmd";
> +    license = licenses.agpl3Only;

```suggestion
    license = licenses.agpl3Plus;
```

https://github.com/greenbone/gvmd?tab=readme-ov-file#license
