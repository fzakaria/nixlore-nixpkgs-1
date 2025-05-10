From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sigstore,tuf: update to fix sigstore build
Date: Sat, 10 May 2025 12:42:57 +0000
Message-ID: <405679.rc2083135464@nixpkgs.nixlore.dev>
In-Reply-To: <405679.rc2083081154@nixpkgs.nixlore.dev>
References: <405679@nixpkgs.nixlore.dev> <405679.rc2083081154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405679#discussion_r2083135464
X-GitHub-Login: mschwaig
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

No need to apologize, honestly. I enjoy giving detailed explanations that tie things together. :D
