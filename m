From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vidmerger : init at 0.3.2
Date: Tue, 19 Mar 2024 07:56:19 +0000
Message-ID: <296636.rc1529886936@nixpkgs.nixlore.dev>
In-Reply-To: <296636.patch.f6a2293c893f@nixpkgs.nixlore.dev>
References: <296636@nixpkgs.nixlore.dev> <296636.patch.f6a2293c893f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296636#discussion_r1529886936
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    cp ${./Cargo.lock} Cargo.lock
> +  '';
> +

```suggestion
```
I don't think this is needed.
