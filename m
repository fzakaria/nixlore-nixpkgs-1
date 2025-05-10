From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sigstore,tuf: update to fix sigstore build
Date: Sat, 10 May 2025 12:38:34 +0000
Message-ID: <405679.rc2083133887@nixpkgs.nixlore.dev>
In-Reply-To: <405679.rc2083081154@nixpkgs.nixlore.dev>
References: <405679@nixpkgs.nixlore.dev> <405679.rc2083081154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405679#discussion_r2083133887
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix b/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
> @@ -10,15 +10,15 @@
>  
>  buildPythonPackage rec {
>    pname = "sigstore-protobuf-specs";
> -  version = "0.4.0";
> +  version = "0.3.2";

Makes sense, thanks for the elaborate explanation and sorry - I should have checked the commit messages in more detail. 

It also really seems to be the only in-tree usage of that particular package, so it should be fine.
