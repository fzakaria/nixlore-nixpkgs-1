From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sqlalchemy_1_4: 1.4.53 -> 1.4.54
Date: Sun, 22 Sep 2024 17:02:08 +0000
Message-ID: <339863.rc1770595056@nixpkgs.nixlore.dev>
In-Reply-To: <339863@nixpkgs.nixlore.dev>
References: <339863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339863#discussion_r1770595056
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
> @@ -47,6 +47,7 @@ python.pkgs.buildPythonApplication rec {
>      "gunicorn"
>      "pyjwt"
>      "pyopenssl"
> +    "sqlalchemy"

Done in #343614
