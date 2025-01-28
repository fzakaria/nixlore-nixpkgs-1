From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmtui: init at 0.1.1
Date: Tue, 28 Jan 2025 09:16:49 +0000
Message-ID: <377364.rc1931792992@nixpkgs.nixlore.dev>
In-Reply-To: <377364.rc1931750661@nixpkgs.nixlore.dev>
References: <377364@nixpkgs.nixlore.dev> <377364.rc1931750661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377364#discussion_r1931792992
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mm/mmtui/package.nix b/pkgs/by-name/mm/mmtui/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SL-RU";
> +    repo = "mmtui";
> +    tag = "v${version}";
> +    hash = "sha256-s+50kz6OODZ0xKz8oNF2YEzk+mLZ6gXXynl8g6Uwdo4=";
> +  };
> +
> +  cargoHash = "sha256-PQaS5aXG6MCVOKfM6Y7dvAd8BA/8BJQvnXTgitMwtf8=";

Huh, why? I am aware of `useFetchCargoVendor`, but where is the doc saying to use it even if not necessary?
