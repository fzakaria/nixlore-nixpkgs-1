From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antiprism: 0.30 -> 0.32
Date: Wed, 06 Nov 2024 23:31:04 +0000
Message-ID: <354091.rc1831852931@nixpkgs.nixlore.dev>
In-Reply-To: <354091.rc1831764683@nixpkgs.nixlore.dev>
References: <354091@nixpkgs.nixlore.dev> <354091.rc1831764683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354091#discussion_r1831852931
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antiprism/package.nix b/pkgs/by-name/an/antiprism/package.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "0.32";
>  
>    src = fetchFromGitHub {
>      owner = "antiprism";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-dD3MH+KectuuKOYF7bqWtGsBo5zz+UMyY/io1tgXbgU=";
> +    sha256 = "sha256-0FkaIsZixYHP45H0gytnzlpRvNd8mMYjW22w15z3RH8=";

Sorry, didn't see that. I'll add a modernization commit since there's some other cleanup in here that needs to be done, too.
