From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsshub: init at 0-unstable-2024-07-08
Date: Thu, 11 Jul 2024 08:01:37 +0000
Message-ID: <325798.rc1673582536@nixpkgs.nixlore.dev>
In-Reply-To: <325798.rc1673535725@nixpkgs.nixlore.dev>
References: <325798@nixpkgs.nixlore.dev> <325798.rc1673535725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325798#discussion_r1673582536
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    owner = "DIYgod";
> +    repo = "RSSHub";
> +    rev = "6a29ca395191e745f991b9a0643a2fa9a66c8730";
> +    hash = "sha256-K7qNPF1vdqhNEjWcysnj20Qaltu3rnhi1bVnIEOTiuk=";
> +  };
> +
> +  patches = [
> +    (substitute {

Hi, I used `substitute` because of https://github.com/NixOS/nixpkgs/issues/237216.
