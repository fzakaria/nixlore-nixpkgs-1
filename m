From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 15 Aug 2024 16:32:53 +0000
Message-ID: <333225.rc1718667546@nixpkgs.nixlore.dev>
In-Reply-To: <333225.rc1718580493@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.rc1718580493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1718667546
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    sql = [
> +      passlib
> +      sqlalchemy
> +      sqlalchemy-json
> +      sqlalchemy-utils
> +    ];
> +    # This isn't defined by upstream actually, but seems to be required.
> +    # Possibly included by using the sqlalchemy[postgresql] extra?

Yeah, a dedicated `postgresql` extra would be great!
