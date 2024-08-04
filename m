From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logdy: init at 0.13.0
Date: Sun, 04 Aug 2024 19:00:48 +0000
Message-ID: <330146.rc1703351787@nixpkgs.nixlore.dev>
In-Reply-To: <330146.patch.aff037092f9c@nixpkgs.nixlore.dev>
References: <330146@nixpkgs.nixlore.dev> <330146.patch.aff037092f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330146#discussion_r1703351787
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logdy/package.nix b/pkgs/by-name/lo/logdy/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "-w"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  # After the build this derivation will generate two binaries.
> +  # The first one is getting renamed besed on the documentation
> +  # The second one is just to launch a demo. This functionnality could be achieved with the first one

```suggestion
  # The second one is just to launch a demo. This functionality could be achieved with the first one
```
