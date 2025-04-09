From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Wed, 09 Apr 2025 07:10:49 +0000
Message-ID: <396518.rc2034636147@nixpkgs.nixlore.dev>
In-Reply-To: <396518.patch.6655ee4f8a2b@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev> <396518.patch.6655ee4f8a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#discussion_r2034636147
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  strictDeps = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Experimental open source slicer for masked stereolithography (resin) printers.";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> Not end with a period (or any punctuation for that matter).

```suggestion
    description = "Experimental open source slicer for masked stereolithography (resin) printers";
```
