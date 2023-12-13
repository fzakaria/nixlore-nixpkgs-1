From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.emoji: 2.8.0 -> 2.9.0
Date: Wed, 13 Dec 2023 11:18:09 +0000
Message-ID: <273772.rc1425211201@nixpkgs.nixlore.dev>
In-Reply-To: <273772.rc1424207308@nixpkgs.nixlore.dev>
References: <273772@nixpkgs.nixlore.dev> <273772.rc1424207308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273772#discussion_r1425211201
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emoji/default.nix b/pkgs/development/python-modules/emoji/default.nix
> @@ -16,7 +16,7 @@ buildPythonPackage rec {
>      owner = "carpedm20";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-fnVY4KwiqvSVYijlDckLq6qDrBJj/rJGMwaQ1mMygek=";
> +    hash = "sha256-unPd0Z9hKN1mNsHleytYaKsnnMhpUn5K0ByH8vHc0AU=";
>    };

AFAIK, @r-ryantm will only trigger based on Repology's data if there's no `updateScript`.
That's why I suggested adding one: this way, it will pick up new versions soon after they land upstream.
