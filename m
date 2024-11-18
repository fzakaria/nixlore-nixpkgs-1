From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2.1
Date: Mon, 18 Nov 2024 21:24:49 +0000
Message-ID: <302861.rc1847295690@nixpkgs.nixlore.dev>
In-Reply-To: <302861.rc1845517628@nixpkgs.nixlore.dev>
References: <302861@nixpkgs.nixlore.dev> <302861.rc1845517628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302861#discussion_r1847295690
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperjam/package.nix b/pkgs/by-name/pa/paperjam/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    hash = "sha256-AMoSiHDKbnVtmNR07sniXruVKH7p/Pl5aey4SF8aMWA=";
> +  };
> +
> +  buildInputs = [
> +    qpdf
> +    libpaper
> +    asciidoc
> +  ] ++ lib.optional stdenv.isDarwin libiconv;

Done
