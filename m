From: "TrueBad0ur" <TrueBad0ur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] rogauracore: init at 1.6.0
Date: Thu, 04 Jan 2024 19:34:54 +0000
Message-ID: <278570.rc1442173398@nixpkgs.nixlore.dev>
In-Reply-To: <278570.rc1441606314@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev> <278570.rc1441606314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570#discussion_r1442173398
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rogauracore/default.nix b/pkgs/tools/misc/rogauracore/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "a872431a59e47c1ab0b2a523e413723bdcd93a6e";
> +    sha256 = "sha256-SeG6B9ksWH4/UjLq5yPncVMTYjqMOxOh2R3N0q29fQ0=";
> +  };
> +
> +  buildInputs = [
> +    libusb1
> +    autoreconfHook
> +    #pkgs.boost

ah, you mean comments, sorry
