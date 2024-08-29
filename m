From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teams-for-linux: 1.4.27 -> 1.9.5
Date: Thu, 29 Aug 2024 01:32:34 +0000
Message-ID: <337868.rc1735457468@nixpkgs.nixlore.dev>
In-Reply-To: <337868.rc1735427160@nixpkgs.nixlore.dev>
References: <337868@nixpkgs.nixlore.dev> <337868.rc1735427160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337868#discussion_r1735457468
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +        "InstantMessaging"
> +        "Chat"
> +      ];
> +    })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +  passthru.tests.version = testers.testVersion {

Just seems to be failing on darwin, passes on linux. Gonna gate it behind linux, for now. I will look into it later on my mac.
