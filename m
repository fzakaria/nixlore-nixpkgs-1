From: "jorikvanveen" <jorikvanveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.0.1
Date: Fri, 01 Nov 2024 13:37:23 +0000
Message-ID: <352663.rc1825827783@nixpkgs.nixlore.dev>
In-Reply-To: <352663.rc1825788111@nixpkgs.nixlore.dev>
References: <352663@nixpkgs.nixlore.dev> <352663.rc1825788111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352663#discussion_r1825827783
X-GitHub-Login: jorikvanveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +      };
> +
> +      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ py-pkgs.typing-extensions ];
> +    })
> +  );
> +
> +  # Not available in nixpkgs
> +  textual-autocomplete = py-pkgs.buildPythonPackage rec {

Thanks for taking the time to review.

Sure, I'm a little confused as to what exactly the conventions are for this though. I assume that this change should be in a separate commit, "textual-autocomplete: init at ...". Can I include that commit in this same PR? And if so, should the PR name be changed?
