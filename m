From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Camshark
Date: Wed, 28 Jan 2026 16:41:00 +0000
Message-ID: <408455.rc2737527083@nixpkgs.nixlore.dev>
In-Reply-To: <408455.patch.aab76733c28d@nixpkgs.nixlore.dev>
References: <408455@nixpkgs.nixlore.dev> <408455.patch.aab76733c28d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408455#discussion_r2737527083
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camshark/package.nix b/pkgs/by-name/ca/camshark/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      pyqt5
> +      pyqtgraph
> +      qscintilla
> +      opencv-python
> +      pidng
> +      pixutils
> +      pyyaml
> +    ]

```suggestion
    (with python3Packages;
    [
      pygobject3
      coloredlogs
      colour
      numpy
      opencv4
      pyqt5
      pyqtgraph
      qscintilla
      opencv-python
      pidng
      pixutils
      pyyaml
    ])
```
