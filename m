From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mpl-scatter-density: fix build
Date: Sun, 04 May 2025 11:02:50 +0000
Message-ID: <404092.rc2072586473@nixpkgs.nixlore.dev>
In-Reply-To: <404092.patch.ff51c326b64d@nixpkgs.nixlore.dev>
References: <404092@nixpkgs.nixlore.dev> <404092.patch.ff51c326b64d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404092#discussion_r2072586473
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpl-scatter-density/default.nix b/pkgs/development/python-modules/mpl-scatter-density/default.nix
> @@ -28,22 +24,13 @@ buildPythonPackage rec {
>      sha256 = "sha256-pDiKJAN/4WFf5icNU/ZGOvw0jqN3eGZHgilm2oolpbE=";

```suggestion
    hash = "sha256-pDiKJAN/4WFf5icNU/ZGOvw0jqN3eGZHgilm2oolpbE=";
```
