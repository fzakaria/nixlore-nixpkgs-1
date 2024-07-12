From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inspector: init at 0.2.0
Date: Fri, 12 Jul 2024 14:18:56 +0000
Message-ID: <326535.rc1675999204@nixpkgs.nixlore.dev>
In-Reply-To: <326535.patch.99c7aa5f0af6@nixpkgs.nixlore.dev>
References: <326535@nixpkgs.nixlore.dev> <326535.patch.99c7aa5f0af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326535#discussion_r1675999204
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inspector/package.nix b/pkgs/by-name/in/inspector/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  buildInputs = [ libadwaita ];
> +
> +  dependencies = with python3Packages; [ pygobject3 ];
> +
> +  dontWrapGApps = true;
> +

Mere suggestion:
```suggestion

  strictDeps = true;

```
