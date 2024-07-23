From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Tue, 23 Jul 2024 18:34:39 +0000
Message-ID: <303758.rc1688524814@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1688524814
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +    runHook postConfigure
> +  '';
> +
> +  postConfigure = ''
> +    mkdir -p \
> +      $out/var/lib/gvm/{scap-data,cert-data,data-objects} \
> +      $out/run/gvmd/gvmd.pid

```suggestion
      $out/run/gvmd/gvmd.pid
```
Why this makes sense?
