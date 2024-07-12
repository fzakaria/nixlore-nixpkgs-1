From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.chromadb: fix by relaxing dependency
Date: Fri, 12 Jul 2024 09:19:20 +0000
Message-ID: <326501.rc1675571139@nixpkgs.nixlore.dev>
In-Reply-To: <326501.rc1675565386@nixpkgs.nixlore.dev>
References: <326501@nixpkgs.nixlore.dev> <326501.rc1675565386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326501#discussion_r1675571139
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-chroma/default.nix b/pkgs/development/python-modules/langchain-chroma/default.nix
> @@ -2,6 +2,7 @@
>    lib,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  chroma-hnswlib,

This is not needed in the end.
I have just removed it.
