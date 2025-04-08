From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyqt6: build QtPdf module, remove unused feature flags
Date: Tue, 08 Apr 2025 16:37:47 +0000
Message-ID: <397111.rc2033605614@nixpkgs.nixlore.dev>
In-Reply-To: <397111.patch.50e6bf72844a@nixpkgs.nixlore.dev>
References: <397111@nixpkgs.nixlore.dev> <397111.patch.50e6bf72844a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397111#discussion_r2033605614
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -103,7 +104,8 @@ buildPythonPackage rec {
>      # ++ lib.optional withConnectivity qtconnectivity
>      ++ lib.optional withMultimedia qtmultimedia
>      ++ lib.optional withWebSockets qtwebsockets
> -    ++ lib.optional withLocation qtlocation;
> +    ++ lib.optional withLocation qtlocation
> +    ++ lib.optional withPdf qtwebengine;

```suggestion
    ++ lib.optional withPdf qpdf;
```
is not sufficient?
