From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Wed, 19 Mar 2025 15:44:55 +0000
Message-ID: <387888.rc2003674287@nixpkgs.nixlore.dev>
In-Reply-To: <387888.r2699057243@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.r2699057243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r2003674287
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/NOTES b/NOTES
> @@ -0,0 +1,3 @@
> +I'm working on a new package, how can I build it without adding it to nixpkgs?:
> +
> +nix-build -E 'with import <nixpkgs> { }; callPackage ./mypackage.nix { }'

probably here. This is probably already in docs/
