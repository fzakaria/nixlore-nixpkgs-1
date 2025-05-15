From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.omemo: init at 1.2.0, python3Packages.twomemo: init at 1.1.0, python3Packages.oldmemo: init at 1.1.0
Date: Thu, 15 May 2025 20:03:23 +0000
Message-ID: <407423.rc2091880634@nixpkgs.nixlore.dev>
In-Reply-To: <407423.rc2091871204@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev> <407423.rc2091871204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423#discussion_r2091880634
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twomemo/default.nix b/pkgs/development/python-modules/twomemo/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Backend implementation of the urn:xmpp:omemo:2 namespace for python-omemo";
> +    homepage = "https://github.com/Syndace/python-twomemo";
> +    changelog = "https://github.com/Syndace/python-twomemo/blob/v${version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    teams = with lib.teams; [ ngi ];

Yes. It's part of a [migration from ngipkgs to nixpkgs](https://github.com/ngi-nix/ngipkgs/issues)
