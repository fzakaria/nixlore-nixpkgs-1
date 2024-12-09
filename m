From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.18.2 -> 0.20.2
Date: Mon, 09 Dec 2024 10:00:04 +0000
Message-ID: <358093.rc1875694800@nixpkgs.nixlore.dev>
In-Reply-To: <358093.rc1861138476@nixpkgs.nixlore.dev>
References: <358093@nixpkgs.nixlore.dev> <358093.rc1861138476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358093#discussion_r1875694800
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -22,19 +21,15 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-ZyjRe4M6RabSKhKCLa1ed1fsF6dkUt2a1c8C/1E48+M=";
> -  # the crate uses an old rust version (currently 1.76)
> -  # nixpkgs only works with the latest rust (currently 1.80)
> -  # so we patch this
> -  cargoPatches = [ ./rust-version.patch ];
> +  cargoHash = "sha256-CIPjJSoHUAF8tCU4NNclsIViu9hWwmsVYpjvySRqqfc=";

Not sure if ofborg is happy enough to show that the upgrade from 0.20.1 to 0.20.2 fixed the issue with different hashes on linux / darwin. Can someone double check ?
Otherwise I'll give that "new fetcher" a try.
