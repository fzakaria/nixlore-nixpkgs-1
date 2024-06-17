From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Mon, 17 Jun 2024 07:26:42 +0000
Message-ID: <319818.rc1642312088@nixpkgs.nixlore.dev>
In-Reply-To: <319818.rc1641980432@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.rc1641980432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1642312088
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "3.7.0";
> +
> +  nodejs = nodejs_18;
> +
> +  src = fetchFromGitHub {
> +    owner = "CleverCloud";
> +    repo = "clever-tools";
> +    rev = "${version}";

Bad habits die hard, this should be fixed now, thanks!
