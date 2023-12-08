From: "manipuladordedados" <manipuladordedados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: 0.4.3 -> 0.5.1
Date: Fri, 08 Dec 2023 00:20:26 +0000
Message-ID: <272748.rc1419792037@nixpkgs.nixlore.dev>
In-Reply-To: <272748.rc1419769090@nixpkgs.nixlore.dev>
References: <272748@nixpkgs.nixlore.dev> <272748.rc1419769090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272748#discussion_r1419792037
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -18,6 +17,8 @@
>  , libcap
>  , liburing
>  , openssl
> +, cereal
> +, cmake

The new version uses cereal, and pkg-config does not recognize it, only cmake does, which is used in the project for such cases.
