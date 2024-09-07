From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.docarray: init at 0.40.0
Date: Sat, 07 Sep 2024 13:43:22 +0000
Message-ID: <296615.rc1748092573@nixpkgs.nixlore.dev>
In-Reply-To: <296615.rc1747821133@nixpkgs.nixlore.dev>
References: <296615@nixpkgs.nixlore.dev> <296615.rc1747821133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296615#discussion_r1748092573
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

A lot of tests depend on Python packages that are not available yet in `nixpkgs`. Even listing the tests names (to list them in `disabledTests`) is not possible without the dependencies. I can't find a way to disable the problematic tests.
