From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-cloud-spanner: 3.54.0 -> 3.55.0
Date: Mon, 02 Jun 2025 05:46:04 +0000
Message-ID: <412176.rc2120119398@nixpkgs.nixlore.dev>
In-Reply-To: <412176.patch.6c52e60f205e@nixpkgs.nixlore.dev>
References: <412176@nixpkgs.nixlore.dev> <412176.patch.6c52e60f205e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412176#discussion_r2120119398
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-spanner/default.nix b/pkgs/development/python-modules/google-cloud-spanner/default.nix
> @@ -19,28 +19,28 @@
> [...]
> -  # testing
> -  google-cloud-monitoring,
> -  mmh3,
> -  mock,
>    opentelemetry-api,
>    opentelemetry-sdk,
>    opentelemetry-semantic-conventions,
> +  google-cloud-monitoring,

Optional: those dependencies were sorted alphabetically before.
