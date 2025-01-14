From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.widlparser: 1.0.12 -> 1.1.5
Date: Tue, 14 Jan 2025 01:01:29 +0000
Message-ID: <353139.rc1913985407@nixpkgs.nixlore.dev>
In-Reply-To: <353139.rc1913429161@nixpkgs.nixlore.dev>
References: <353139@nixpkgs.nixlore.dev> <353139.rc1913429161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353139#discussion_r1913985407
X-GitHub-Login: natsukium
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

Yes, they must.
But I am not familiar with or interested in those packages.
I will maintain them as a Python maintainer, but I don't want to be the maintainer of them because they make a lot of noise.😇
