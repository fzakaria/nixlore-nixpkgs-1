From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop(aarch64-linux): 7.36.0 -> 7.46.0-1 from COPR
Date: Wed, 05 Mar 2025 13:05:25 +0000
Message-ID: <384032.rc1981361193@nixpkgs.nixlore.dev>
In-Reply-To: <384032.patch.ab0d5eef9b93@nixpkgs.nixlore.dev>
References: <384032@nixpkgs.nixlore.dev> <384032.patch.ab0d5eef9b93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384032#discussion_r1981361193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/update.sh b/pkgs/by-name/si/signal-desktop/update.sh
> @@ -9,31 +9,25 @@ curl_github() {
>    curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"

Now that this function is only used once, we can inline it.
