From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added mccartykim to maintainers for llm
Date: Sat, 07 Sep 2024 00:36:05 +0000
Message-ID: <340225.rc1747839003@nixpkgs.nixlore.dev>
In-Reply-To: <340225.patch.688184a5fcb5@nixpkgs.nixlore.dev>
References: <340225@nixpkgs.nixlore.dev> <340225.patch.688184a5fcb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340225#discussion_r1747839003
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
> @@ -81,7 +81,10 @@ let
>        changelog = "https://github.com/simonw/llm/releases/tag/${version}";
>        license = licenses.asl20;
>        mainProgram = "llm";
> -      maintainers = with maintainers; [ aldoborrero ];
> +      maintainers = with maintainers; [

Split this in a separate commit (no need for opening another PR):

`python3Packages.llm: add mccartykim to meta.maintainers`
