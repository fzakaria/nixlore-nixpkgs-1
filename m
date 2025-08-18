From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tdigest: 2.2.0 -> 2.2.1
Date: Mon, 18 Aug 2025 10:57:14 +0000
Message-ID: <408184.rc2282061922@nixpkgs.nixlore.dev>
In-Reply-To: <408184.rc2276565624@nixpkgs.nixlore.dev>
References: <408184@nixpkgs.nixlore.dev> <408184.rc2276565624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408184#discussion_r2282061922
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tdigest/default.nix b/pkgs/development/ocaml-modules/tdigest/default.nix
> @@ -9,16 +9,16 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-Z2rOaiNGvVDbRwf5XfoNIcenQdrE3fxHnfzyi6Ki2Ic=";
> +    sha256 = "sha256-faJ8ZQ7AWDHWfyQ2jq6+8TMe4G4NLjqHxYzLzt2LGh4=";
>    };
>  
> -  minimalOCamlVersion = "4.14";
> +  minimalOCamlVersion = "4.10";

It’s also wrong: `"5.1"` would be a better choice.
