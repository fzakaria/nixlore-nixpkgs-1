From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.docarray: init at 0.40.0
Date: Sat, 07 Sep 2024 15:08:09 +0000
Message-ID: <296615.rc1748327126@nixpkgs.nixlore.dev>
In-Reply-To: <296615.rc1747821133@nixpkgs.nixlore.dev>
References: <296615@nixpkgs.nixlore.dev> <296615.rc1747821133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296615#discussion_r1748327126
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docarray/default.nix b/pkgs/development/python-modules/docarray/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    ];
> +    epsilla = [
> +      # pyepsilla
> +    ];
> +  };
> +
> +  pythonImportsCheck = [ "docarray" ];
> +

I have successfully packaged the missing Python packages locally, i.e. `mktestdocs` and `pyepsilla`. All the tests work with them. Should I push them to `nixpkgs` before finishing (and fixing) this PR?
