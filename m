From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinact: init at 0.1.2
Date: Mon, 16 Oct 2023 19:31:58 +0000
Message-ID: <261397.rc1361180377@nixpkgs.nixlore.dev>
In-Reply-To: <261397.rc1361056179@nixpkgs.nixlore.dev>
References: <261397@nixpkgs.nixlore.dev> <261397.rc1361056179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261397#discussion_r1361180377
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pinact/default.nix b/pkgs/development/tools/misc/pinact/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "pinact";
> +    rev = "v${version}";
> +    hash = "sha256-OQo21RHk0c+eARKrA2qB4NAWWanb94DOZm4b9lqDz8o=";
> +  };
> +
> +  vendorHash = "sha256-g7rdIE+w/pn70i8fOmAo/QGjpla3AUWm7a9MOhNmrgE=";
> +
> +  doCheck = false;

I didn't understand what this flag was. 🙇‍♂️  I added version tests, so I think this should be `true`.

https://github.com/NixOS/nixpkgs/pull/261397/commits/b819b61d91b61789e3f59005ebb0645c07cf7e73#diff-fa2d5b5d9f78fd26b25385f9f0f04acd1f4b57d2f8cac71b96faa217dc47c2c1R23
