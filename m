From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: init at 1.1.2
Date: Sun, 21 Apr 2024 03:01:59 +0000
Message-ID: <305300.rc1573555482@nixpkgs.nixlore.dev>
In-Reply-To: <305300.patch.6aa41d8cca12@nixpkgs.nixlore.dev>
References: <305300@nixpkgs.nixlore.dev> <305300.patch.6aa41d8cca12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305300#discussion_r1573555482
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      name = "install-executables.patch";
> +      url = "https://github.com/pierotofy/OpenSplat/commit/b4c4176819b508978583b7ebf66306171807a8e6.patch";
> +      hash = "sha256-BUgPMcO3lt3ZEzv24u36k3aTEIoloOhxrCGi1KQ5Epk=";
> +    })
> +  ];
> +  postPatch = ''

```suggestion
  ];
  
  postPatch = ''
```
