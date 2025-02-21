From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] garmindb: init at 3.6.3
Date: Fri, 21 Feb 2025 17:46:50 +0000
Message-ID: <383553.rc1965938307@nixpkgs.nixlore.dev>
In-Reply-To: <383553.rc1965936836@nixpkgs.nixlore.dev>
References: <383553@nixpkgs.nixlore.dev> <383553.rc1965936836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383553#discussion_r1965938307
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garmindb/package.nix b/pkgs/by-name/ga/garmindb/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "tqdm"
> +    "fitfile"
> +    "tcxfile"
> +    "idbutils"
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)

Didn't know that was a thing. Will do.
