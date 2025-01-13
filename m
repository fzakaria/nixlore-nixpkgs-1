From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.widlparser: 1.0.12 -> 1.1.5
Date: Mon, 13 Jan 2025 16:00:58 +0000
Message-ID: <353139.rc1913429161@nixpkgs.nixlore.dev>
In-Reply-To: <353139.patch.d76be85c4151@nixpkgs.nixlore.dev>
References: <353139@nixpkgs.nixlore.dev> <353139.patch.d76be85c4151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353139#discussion_r1913429161
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kdl-py/default.nix b/pkgs/development/python-modules/kdl-py/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "Parser for the KDL language";
> +    homepage = "https://github.com/tabatkins/kdlpy";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

New packages must have a maintainer?

LGTM otherwise.
