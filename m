From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] grafana: 12.0.1+security-01 -> 12.0.2
Date: Sat, 28 Jun 2025 08:47:49 +0000
Message-ID: <419781.rc2173176893@nixpkgs.nixlore.dev>
In-Reply-To: <419781.rc2170844216@nixpkgs.nixlore.dev>
References: <419781@nixpkgs.nixlore.dev> <419781.rc2170844216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419781#discussion_r2173176893
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -29,19 +29,19 @@ let
>    patchGoVersion = ''
>      find . -name go.mod -not -path "./.bingo/*" -print0 | while IFS= read -r -d ''' line; do
>        substituteInPlace "$line" \
> -        --replace-fail "go 1.24.3" "go 1.24.2"
> +        --replace-fail "go 1.24.4" "go 1.24.4"

Fixed it in https://github.com/NixOS/nixpkgs/pull/420720
