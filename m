From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Mon, 25 Nov 2024 00:15:58 +0000
Message-ID: <353086.rc1855638407@nixpkgs.nixlore.dev>
In-Reply-To: <353086.rc1832647846@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.rc1832647846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1855638407
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    mainProgram = "sqlcipher3";
> +    homepage = "https://github.com/coleifer/sqlcipher3";
> +    description = "Python 3 bindings for SQLCipher";
> +    platforms = platforms.unix;

> @phaer that was your code, would you mind to edit this? (Push to belamu:353082-bump-signal-export-to-3.2.0 should be possible for you)

Sorry, I've been busy and the invitation expired. Can you try adding the test hook and removing this line, before we go back and forth on this again? :)
