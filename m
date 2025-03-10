From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badgemagic-rs: init at 0-unstable-2024-08-01
Date: Mon, 10 Mar 2025 16:11:24 +0000
Message-ID: <369134.rc1987612099@nixpkgs.nixlore.dev>
In-Reply-To: <369134.patch.3aa53a417b9b@nixpkgs.nixlore.dev>
References: <369134@nixpkgs.nixlore.dev> <369134.patch.3aa53a417b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369134#discussion_r1987612099
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badgemagic-rs/package.nix b/pkgs/by-name/ba/badgemagic-rs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fossasia";
> +    repo = "badgemagic-rs";
> +    rev = "e7989e7";
> +    hash = "sha256-LNcYYMoavF4Ir+LBBx5iU5PviMIoT4szZT0A9PViGtk=";
> +  };
> +
> +  cargoHash = "sha256-T11DNcxg3oPLYGT6s6XmO/py0J8ATMfYEphgVsx3RK8=";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "";
```
We recently switched to a new fetcher for cargo dependencies
