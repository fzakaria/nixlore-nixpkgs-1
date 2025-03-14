From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 2025.3.2 -> 2025.3.3
Date: Fri, 14 Mar 2025 17:34:02 +0000
Message-ID: <389799.rc1995999911@nixpkgs.nixlore.dev>
In-Reply-To: <389799.patch.4195d3baf333@nixpkgs.nixlore.dev>
References: <389799@nixpkgs.nixlore.dev> <389799.patch.4195d3baf333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389799#discussion_r1995999911
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
> @@ -23,7 +23,7 @@ buildPythonPackage rec {
>      owner = "Cereal2nd";
>      repo = "velbus-aio";
>      tag = version;
> -    hash = "sha256-hcVKJq+3cnhHtYc27lAj92CHzW3woCxU9dJ5lvj5Kgc=";
> +    hash = "sha256-4lfxY8+EUtTAyRB40p+nShzmC3Qbxu6MJn9Zo7bImyk=";
>      fetchSubmodules = true;

There don't seem to be any submodules left.
