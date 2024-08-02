From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinytag: init at 1.10.1
Date: Fri, 02 Aug 2024 09:57:26 +0000
Message-ID: <331372.rc1701626256@nixpkgs.nixlore.dev>
In-Reply-To: <331372.rc1699305149@nixpkgs.nixlore.dev>
References: <331372@nixpkgs.nixlore.dev> <331372.rc1699305149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331372#discussion_r1701626256
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinytag/default.nix b/pkgs/development/python-modules/tinytag/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  preConfigure = ''
> +    mkdir -p .github
> +    touch .github/{README.md,LICENSE}
> +  '';

Hmm that definitively not that case for `tinytag`, I think i got confused with `library`, which I was working on (tinytag is a dep of library)
