From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Tue, 13 May 2025 20:25:01 +0000
Message-ID: <405753.rc2087576286@nixpkgs.nixlore.dev>
In-Reply-To: <405753.rc2087057750@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev> <405753.rc2087057750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#discussion_r2087576286
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/setup-hook.sh b/pkgs/development/python-modules/pysdl3/setup-hook.sh
> @@ -0,0 +1,3 @@
> +export SDL_CHECK_VERSION=0

Sorry, I confused it with the `SDL_CHECK_BINARY_VERSION` variable. Ignore this suggestion.
