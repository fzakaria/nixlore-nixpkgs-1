From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: init at 0.6.0
Date: Fri, 01 Mar 2024 08:46:22 +0000
Message-ID: <292333.rc1508667921@nixpkgs.nixlore.dev>
In-Reply-To: <292333.patch.10a27df4d64a@nixpkgs.nixlore.dev>
References: <292333@nixpkgs.nixlore.dev> <292333.patch.10a27df4d64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292333#discussion_r1508667921
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      "reis-0.1.0" = "sha256-sRZqm6QdmgqfkTjEENV8erQd+0RL5z1+qjdmY18W3bA=";
> +    };
> +  };
> +
> +  meta = {
> +    description = "A software KVM switch for sharing a mouse and keyboard with multiple hosts through the network";
> +    homepage = "https://github.com/feschber/lan-mouse";
> +    license = lib.licenses.gpl3Only;

Will allow tools (e.g., `nix-update`) to add a link to the commit message/PR description.

```suggestion
    changelog = "https://github.com/feschber/lan-mouse/releases/tag/v${version}";
    license = lib.licenses.gpl3Only;
```
