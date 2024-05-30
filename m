From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sphinxawesome-theme: init at 5.1.4
Date: Thu, 30 May 2024 11:57:46 +0000
Message-ID: <314095.rc1620570890@nixpkgs.nixlore.dev>
In-Reply-To: <314095.rc1620561658@nixpkgs.nixlore.dev>
References: <314095@nixpkgs.nixlore.dev> <314095.rc1620561658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314095#discussion_r1620570890
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxawesome-theme/default.nix b/pkgs/development/python-modules/sphinxawesome-theme/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-OwikuKJrPo4vNaud/9JToYYJePV6Kew8izYbr/qKTtQ=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "^7.2,<7.3" ">=7.3"
> +  '';

I didn't knew that existed :o

Cant make it work though, may you help me on this one?
