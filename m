From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: init at 0.6.0
Date: Thu, 29 Feb 2024 13:58:14 +0000
Message-ID: <292333.rc1507627876@nixpkgs.nixlore.dev>
In-Reply-To: <292333.patch.10a27df4d64a@nixpkgs.nixlore.dev>
References: <292333@nixpkgs.nixlore.dev> <292333.patch.10a27df4d64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292333#discussion_r1507627876
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "A software KVM switch for sharing a mouse and keyboard with multiple hosts through the network";
> +    homepage = "https://github.com/feschber/lan-mouse";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = pname;

```suggestion
    mainProgram = "lan-mouse";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
