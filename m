From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pw3270: init at 5.4
Date: Wed, 22 Nov 2023 14:13:33 +0000
Message-ID: <268994.rc1402129548@nixpkgs.nixlore.dev>
In-Reply-To: <268994.patch.3a46f755ff10@nixpkgs.nixlore.dev>
References: <268994@nixpkgs.nixlore.dev> <268994.patch.3a46f755ff10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268994#discussion_r1402129548
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib3270/package.nix b/pkgs/by-name/li/lib3270/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  enableParallelBuilds = true;
> +
> +  meta = with lib; {
> +    description = "TN3270 client Library";
> +    homepage = "https://github.com/PerryWerneck/lib3270";
> +    license = licenses.lgpl3;

```suggestion
    license = licenses.lgpl3Plus;
```
