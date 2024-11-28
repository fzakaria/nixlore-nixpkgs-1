From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-sync-client: init at 1.8.0
Date: Thu, 28 Nov 2024 18:37:05 +0000
Message-ID: <359637.rc1862588819@nixpkgs.nixlore.dev>
In-Reply-To: <359637.rc1862542849@nixpkgs.nixlore.dev>
References: <359637@nixpkgs.nixlore.dev> <359637.rc1862542849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359637#discussion_r1862588819
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox-sync-client/package.nix b/pkgs/by-name/fi/firefox-sync-client/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "firefox-sync-client";
> +  version = "1.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Mikescher";
> +    repo = "firefox-sync-client";
> +    rev = "v${version}";
> +    sha256 = "sha256-Ax+v4a8bVuym1bp9dliXX85PXJk2Qlik3ME+adGiL1s=";

> (rev = <tag> is what's used in the documentation, never rev = refs/tags/<tag>. So will keep it as-is).

This doesn't mean it's correct. See https://github.com/NixOS/nixpkgs/issues/162454

It is also being [widely adopted](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22refs%2Ftags%22&type=code) across the tree
