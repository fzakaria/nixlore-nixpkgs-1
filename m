From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jpilot: init at 2.0.2
Date: Tue, 29 Oct 2024 03:19:27 +0000
Message-ID: <350040.rc1820027925@nixpkgs.nixlore.dev>
In-Reply-To: <350040.patch.912167e3e84b@nixpkgs.nixlore.dev>
References: <350040@nixpkgs.nixlore.dev> <350040.patch.912167e3e84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350040#discussion_r1820027925
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pilot-link/package.nix b/pkgs/by-name/pi/pilot-link/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "14338868111ce592c7ca7918a1f8a32ceecb7caf";
> +    hash = "sha256-3b5T/QnRZawnjTgwvQKUbJTE/NiJ93eU2+qbRFuI13I";
> +  };
> +
> +  patches =
> +    [ ./configure-checks.patch ]
> +    ++ lib.optionals enableConduits [ ./format-string-literals.patch ]
> +    ++ lib.optionals enableLibpng [ ./pilot-link-png14.patch ];

Add comment here: why it is necessary (what changes are made? Intention?), upstream tracking link
