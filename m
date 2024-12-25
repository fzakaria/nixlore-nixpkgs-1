From: "geodic" <geodic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 22:20:46 +0000
Message-ID: <368048.rc1897490829@nixpkgs.nixlore.dev>
In-Reply-To: <368048.rc1897472067@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.rc1897472067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897490829
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,242 @@
> [...]
> +          "Utility"
> +          "TerminalEmulator"
> +          "System"
> +        ];
> +      })
> +    ];
> +
> +    electronVersion = "29.4.6";

Using latest electron requires node-abi to be updated... Would a patch be preferrable or the jq approach as used in the other package.json modification?
