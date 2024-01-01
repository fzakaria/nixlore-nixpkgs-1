From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: init at 0.10.1
Date: Mon, 01 Jan 2024 20:26:51 +0000
Message-ID: <278126.rc1439080933@nixpkgs.nixlore.dev>
In-Reply-To: <278126.patch.19e0a58bcc6f@nixpkgs.nixlore.dev>
References: <278126@nixpkgs.nixlore.dev> <278126.patch.19e0a58bcc6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278126#discussion_r1439080933
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    };
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "wivrn";
> +  version = "0.10.1";
> +
> +  CPM_LOCAL_PACKAGES_ONLY = "ON";

Maybe move closer to `cmakeFlags` because this is effective during the configuration phase?
