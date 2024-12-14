From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bk7231tools: init at 2.0.2
Date: Sat, 14 Dec 2024 19:40:40 +0000
Message-ID: <363371.rc1885367805@nixpkgs.nixlore.dev>
In-Reply-To: <363371.patch.b24892b5b2a0@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev> <363371.patch.b24892b5b2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371#discussion_r1885367805
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-datastruct/default.nix b/pkgs/development/python-modules/py-datastruct/default.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python3,

```suggestion
  poetry-core,
```
Inside `python-modules`, call dependencies normally. The `callPackage` in `python-packages.nix` is modified to also include python dependencies in the top-level.
