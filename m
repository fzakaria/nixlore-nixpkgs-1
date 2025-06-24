From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] libxmp: 4.6.0 -> 4.6.3; cleanup
Date: Tue, 24 Jun 2025 03:38:11 +0000
Message-ID: <419035.rc2162895030@nixpkgs.nixlore.dev>
In-Reply-To: <419035@nixpkgs.nixlore.dev>
References: <419035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419035#discussion_r2162895030
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
> @@ -17,14 +17,14 @@ let
>  in
>  python3.pkgs.buildPythonApplication rec {
>    pname = "matrix-synapse";
> -  version = "1.131.0";
> +  version = "1.132.0";

Why is this commit included? Seems unrelated.
