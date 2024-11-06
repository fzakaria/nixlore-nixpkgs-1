From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.terminaltables3: init at 4.0.0
Date: Wed, 06 Nov 2024 08:23:35 +0000
Message-ID: <353928.rc1830571153@nixpkgs.nixlore.dev>
In-Reply-To: <353928.rc1830522109@nixpkgs.nixlore.dev>
References: <353928@nixpkgs.nixlore.dev> <353928.rc1830522109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353928#discussion_r1830571153
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-Tj7v4gmqiQBaCjTRUlc5QkVpcp7im15kqN1Rxevat38=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Display simple tables in terminals";
> +    homepage = "https://github.com/matthewdeanmartin/terminaltables3";
> +    license = licenses.mit;

I'm kind of just adding this in parallel to the other package that's archived, to which this is the drop in replacement to. I was actually considering to just update the old definition but it sadly exports under a different namespace in python and I thought it's best to not break that compatibility for people.

This was really not an oversight but an active choice. If you really want me to maintain this, I can. But is that really necessary?
