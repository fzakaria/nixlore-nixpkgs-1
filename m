From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: init at 0.6.0
Date: Thu, 29 Feb 2024 13:43:56 +0000
Message-ID: <292333.rc1507606219@nixpkgs.nixlore.dev>
In-Reply-To: <292333.patch.10a27df4d64a@nixpkgs.nixlore.dev>
References: <292333@nixpkgs.nixlore.dev> <292333.patch.10a27df4d64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292333#discussion_r1507606219
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "reis-0.1.0" = "sha256-sRZqm6QdmgqfkTjEENV8erQd+0RL5z1+qjdmY18W3bA=";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "Mouse & keyboard sharing via LAN";

```suggestion
    description = "A software KVM switch for sharing a mouse and keyboard with multiple hosts through the network";
```
