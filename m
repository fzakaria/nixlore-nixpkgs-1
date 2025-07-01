From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Tue, 01 Jul 2025 14:25:53 +0000
Message-ID: <420437.rc2177752484@nixpkgs.nixlore.dev>
In-Reply-To: <420437.patch.b96dd66941fa@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.patch.b96dd66941fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2177752484
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cdxj-indexer/default.nix b/pkgs/development/python-modules/cdxj-indexer/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "webrecorder";
> +    repo = "cdxj-indexer";
> +    tag = "v${version}";
> +    hash = "sha256-E3b/IfjngyXhWvRYP9CkQGvBFeC8pAm4KxZA9MwOo4s=";
> +  };
> +
> +  # This upstream performs the questionable practice of pinning transitive
> +  # dependencies to resolve conflicts.

Just out of curiosity why is this so important to mention here?
