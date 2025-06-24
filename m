From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] libxmp: 4.6.0 -> 4.6.3; cleanup
Date: Tue, 24 Jun 2025 13:51:26 +0000
Message-ID: <419035.rc2164070923@nixpkgs.nixlore.dev>
In-Reply-To: <419035.rc2162895030@nixpkgs.nixlore.dev>
References: <419035@nixpkgs.nixlore.dev> <419035.rc2162895030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419035#discussion_r2164070923
X-GitHub-Login: mdaniels5757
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

Not sure how I managed to mistakenly include that! Removed, thanks for catching it!
