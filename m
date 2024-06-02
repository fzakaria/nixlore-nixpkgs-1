From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/languages-frameworks/python: update
Date: Sun, 02 Jun 2024 11:08:50 +0000
Message-ID: <316591.rc1623385730@nixpkgs.nixlore.dev>
In-Reply-To: <316591.patch.513573a582c7@nixpkgs.nixlore.dev>
References: <316591@nixpkgs.nixlore.dev> <316591.patch.513573a582c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316591#discussion_r1623385730
X-GitHub-Login: mweinelt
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

Commit message says "enable check phase" :thinking:
