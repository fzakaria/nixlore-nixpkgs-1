From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.distrax: 0.1.4 -> 0.1.5
Date: Tue, 21 Nov 2023 17:22:36 +0000
Message-ID: <268921.rc1400929478@nixpkgs.nixlore.dev>
In-Reply-To: <268921.patch.7a4fbcb452d0@nixpkgs.nixlore.dev>
References: <268921@nixpkgs.nixlore.dev> <268921.patch.7a4fbcb452d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268921#discussion_r1400929478
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
> @@ -34,6 +40,26 @@ buildPythonPackage rec {
>      "distrax"
>    ];
>  
> +  disabledTests = [
> +    # AssertionError on numerical values
> +    # Reported upstream in https://github.com/google-deepmind/distrax/issues/267

❤️
