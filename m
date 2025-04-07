From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsdns: init at 1.2.1
Date: Mon, 07 Apr 2025 15:56:16 +0000
Message-ID: <396558.rc2031553806@nixpkgs.nixlore.dev>
In-Reply-To: <396558.rc2031537058@nixpkgs.nixlore.dev>
References: <396558@nixpkgs.nixlore.dev> <396558.rc2031537058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396558#discussion_r2031553806
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/letsdns/package.nix b/pkgs/by-name/le/letsdns/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    # These tests require private upstream certificates
> +    "tests/test_action.py"
> +  ];
> +
> +  env = {
> +    UNITTEST_CONF = "tests/citest.conf";
> +  };
> +

@awwpotato Interesting, I'll need to read up on this feature. The first few search results seem to refer to [this project](https://github.com/Mic92/nix-update/). Is that what you suggest me looking into?
