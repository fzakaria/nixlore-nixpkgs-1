From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corestore: init at 7.1.0
Date: Sat, 03 May 2025 11:09:52 +0000
Message-ID: <403881.rc2072374191@nixpkgs.nixlore.dev>
In-Reply-To: <403881.patch.9905f0ed3980@nixpkgs.nixlore.dev>
References: <403881@nixpkgs.nixlore.dev> <403881.patch.9905f0ed3980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403881#discussion_r2072374191
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corestore/package.nix b/pkgs/by-name/co/corestore/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  postPatch = ''
> +    cp ${./package-lock.json} ./package-lock.json
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A simple corestore that wraps a random-access-storage module";

```suggestion
    description = "Simple corestore that wraps a random-access-storage module";
```
