From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Tue, 15 Jul 2025 15:15:34 +0000
Message-ID: <398998.rc2207808164@nixpkgs.nixlore.dev>
In-Reply-To: <398998.rc2207569541@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev> <398998.rc2207569541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#discussion_r2207808164
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltachat-tauri/package.nix b/pkgs/by-name/de/deltachat-tauri/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit pname version src;
> +    hash = "sha256-WUk6PoTSHDL/9wZVwDLksfuIBs8hTxjG4aeAMDUaB8o=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-PntpKkF5Z7lXd3zIbuIdI2m9iNmQkFqidTKuOUJT6zs=";

https://github.com/user-attachments/assets/cdd18d17-d43f-42ae-b5be-7e06da1e84aa
can reproduce, but I haven't looked into the problem further than that.
I did not add any icon manually in the menus, besides the app icon for the sourcecodelink option in the help menu of webxdc windows .
https://github.com/user-attachments/assets/d3ef5b18-19f1-4b1f-88fa-857cc5596d56
