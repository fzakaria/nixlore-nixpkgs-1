From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.docarray: init at 0.40.0
Date: Sun, 08 Sep 2024 13:28:10 +0000
Message-ID: <296615.rc1749233550@nixpkgs.nixlore.dev>
In-Reply-To: <296615.rc1747821133@nixpkgs.nixlore.dev>
References: <296615@nixpkgs.nixlore.dev> <296615.rc1747821133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296615#discussion_r1749233550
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

`pyepsilla` depends on #338831 and on the latest version of `posthog` that should be updated by auto updates.
