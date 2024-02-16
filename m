From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lexilang: init at 1.0.1
Date: Fri, 16 Feb 2024 19:22:53 +0000
Message-ID: <281850.rc1492898397@nixpkgs.nixlore.dev>
In-Reply-To: <281850.patch.df1a3263407a@nixpkgs.nixlore.dev>
References: <281850@nixpkgs.nixlore.dev> <281850.patch.df1a3263407a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281850#discussion_r1492898397
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lexilang/default.nix b/pkgs/development/python-modules/lexilang/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-QAKJZRc29GssiLX2q9oRr5SYfaTDDrlk7EELiMxWiSU";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  doCheck = false;

Please add a comment above doCheck, explaining why it's disabled?
