From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 01:44:31 +0000
Message-ID: <277394.rc1437944051@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437910938@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437910938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1437944051
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "sha256-wE5DrFOP6vsCnbo8SXIgenBPX83w7icevd3QPZa134U=";
> +  };
> +
> +  propagatedBuildInputs = [ commandlines ];
> +
> +  meta = with lib; {
> +    description = "Cross-platform command line application that generates file hash digests and performs file integrity checks via file hash digest comparisons";
> +    platforms = platforms.all;

removed
