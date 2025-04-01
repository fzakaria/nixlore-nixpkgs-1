From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.swh-storage: init at 3.1.0
Date: Tue, 01 Apr 2025 13:08:34 +0000
Message-ID: <394954.rc2022822507@nixpkgs.nixlore.dev>
In-Reply-To: <394954.rc2022812379@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev> <394954.rc2022812379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954#discussion_r2022822507
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotille/default.nix b/pkgs/development/python-modules/plotille/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    pendulum
> +    pytestCheckHook
> +    pytest-mock
> +  ];
> +
> +  meta = {
> +    description = "Plot in the terminal using braille dots";
> +    homepage = "https://github.com/tammoippen/plotille";

Fixed.
