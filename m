From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 0.4.23-alpha
Date: Tue, 04 Feb 2025 19:59:37 +0000
Message-ID: <379376.rc1941813042@nixpkgs.nixlore.dev>
In-Reply-To: <379376.rc1941749135@nixpkgs.nixlore.dev>
References: <379376@nixpkgs.nixlore.dev> <379376.rc1941749135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379376#discussion_r1941813042
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "plakar";
> +  version = "0.4.24-alpha";
> +
> +  src = fetchFromGitHub {
> +    owner = "PlakarKorp";
> +    repo = "plakar";
> +    tag = "v${version}";
> +    hash = "sha256-sAhBKIpPQL4n948ttICTUgvF7QbqqjYh+EdilEfu9XI=";

i've changed to 0.4.23 because there's some issues with vendored directory and it's not building.
AFAIK there will be a beta release next week, it's shouldn't be a problem
