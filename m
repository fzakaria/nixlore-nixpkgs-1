From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-builder: Add missing dependency packaging
Date: Wed, 09 Apr 2025 17:26:43 +0000
Message-ID: <396745.rc2035818128@nixpkgs.nixlore.dev>
In-Reply-To: <396745.patch.c7bba63404ba@nixpkgs.nixlore.dev>
References: <396745@nixpkgs.nixlore.dev> <396745.patch.c7bba63404ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396745#discussion_r2035818128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-builder/default.nix b/pkgs/development/python-modules/ansible-builder/default.nix
> @@ -40,6 +41,7 @@ buildPythonPackage rec {
>      jsonschema
>      requirements-parser

Is that even used https://github.com/search?q=repo%3Aansible%2Fansible-builder%20requirements-parser&type=code ?
