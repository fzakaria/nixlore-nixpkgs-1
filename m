From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Sun, 20 Oct 2024 17:29:32 +0000
Message-ID: <349472.rc1807899098@nixpkgs.nixlore.dev>
In-Reply-To: <349472.rc1807386373@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev> <349472.rc1807386373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#discussion_r1807899098
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sotabenchapi/default.nix b/pkgs/development/python-modules/sotabenchapi/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-thbVH4aLmEgi8K17PkmbUg4nHqGj+dEiXPDILjvQMzk=";
> +  };
> +
> +  postPatch = ''
> +    touch requirements.txt
> +  '';

Will do now.
