From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Tue, 11 Mar 2025 16:35:00 +0000
Message-ID: <387888.rc1989704338@nixpkgs.nixlore.dev>
In-Reply-To: <387888.rc1989646955@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.rc1989646955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r1989704338
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    tag = "v${version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-+pMXWXGHyyBx3N0kiro9NS0mPmSQzzBmp+pkoBLH7z0=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-6vD0XjGH1PXjiRjgnHWSZSixXOc2Yecui8U5FAGefBU=";
> +

Applied the change, although have to mention its an odd change. I haven't checked the logs but I wonder why this happens.
