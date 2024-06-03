From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/languages-frameworks/python: update
Date: Mon, 03 Jun 2024 14:07:29 +0000
Message-ID: <316591.rc1624524296@nixpkgs.nixlore.dev>
In-Reply-To: <316591.rc1623385730@nixpkgs.nixlore.dev>
References: <316591@nixpkgs.nixlore.dev> <316591.rc1623385730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316591#discussion_r1624524296
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1041,6 +1041,14 @@ buildPythonPackage rec {
>      libxslt
>    ];
>  
> +  # tests are meant to be ran "in-place" in the same directory as src
> +  doCheck = false;

I guess the test ran in my imaginary machine.🤷
