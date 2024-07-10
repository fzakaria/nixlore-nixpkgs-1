From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Package.ssort: init at 0.13.0
Date: Wed, 10 Jul 2024 18:34:00 +0000
Message-ID: <324722.rc1672773273@nixpkgs.nixlore.dev>
In-Reply-To: <324722.rc1672626656@nixpkgs.nixlore.dev>
References: <324722@nixpkgs.nixlore.dev> <324722.rc1672626656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324722#discussion_r1672773273
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  preCheck = ''
> +    substituteInPlace tests/test_executable.py \
> +      --replace-fail '["ssort"]' "['${placeholder "out"}/bin/ssort']" \
> +      --replace-fail '["ssort",' "['${placeholder "out"}/bin/ssort',"
> +  '';

> but this is ok too.

Yes, it's ok too. I know. Your solution works too.

We need **consensus** to move forward. Either you wait for natsukium to answer. Or you can try his solution.
There are many different ways to do things and there isn't one right.
I can only tell you what I would do. I would try his solution. And see if it works fine. But then, you do you. You could wait for him. I know this is something basic and simple. And not important, yes...
I'm just trying to offer a shortcut here, while he hasn't answered you. Maybe it can speed things a bit. So you get your PR merged sooner rather than later.

Goal of reviews is consensus.

My suggestion is to take shortcuts [like the one I offered] to establish consensus earlier.

Hope it makes sense.
