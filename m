From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.langgraph*: fix `updateScript`, upgrade to latest
Date: Mon, 07 Apr 2025 21:45:46 +0000
Message-ID: <396103.rc2032050390@nixpkgs.nixlore.dev>
In-Reply-To: <396103.rc2029990054@nixpkgs.nixlore.dev>
References: <396103@nixpkgs.nixlore.dev> <396103.rc2029990054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396103#discussion_r2032050390
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-prebuilt/default.nix b/pkgs/development/python-modules/langgraph-prebuilt/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  pytest-mock,
> +  pytestCheckHook,
> +
> +  # passthru
> +  nix-update-script,
> +}:
> +# langgraph-prebuilt isn't meant to be a standalone package but is bundled into langgraph at build time.
> +# It exists so the langgraph team can iterate on it without having to rebuild langgraph.

@GaetanLepage if you're good with this, please approve so we can get it merged.
