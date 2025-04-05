From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.langgraph*: fix `updateScript`, upgrade to latest
Date: Sat, 05 Apr 2025 16:54:19 +0000
Message-ID: <396103.rc2029922929@nixpkgs.nixlore.dev>
In-Reply-To: <396103.rc2029821703@nixpkgs.nixlore.dev>
References: <396103@nixpkgs.nixlore.dev> <396103.rc2029821703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396103#discussion_r2029922929
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-prebuilt/default.nix b/pkgs/development/python-modules/langgraph-prebuilt/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    extraArgs = [
> +      "--version-regex"
> +      "prebuilt==(\\d+\\.\\d+\\.\\d+)"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Prebuilt agents add-on for Langgraph. Should always be bundled with langgraph.";

I always forget about the "don't end sentences with periods" preference
