From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csv-tui: init at 1.1
Date: Sat, 17 Aug 2024 20:13:20 +0000
Message-ID: <334839.rc1720828080@nixpkgs.nixlore.dev>
In-Reply-To: <334839.rc1720791435@nixpkgs.nixlore.dev>
References: <334839@nixpkgs.nixlore.dev> <334839.rc1720791435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334839#discussion_r1720828080
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csv-tui/package.nix b/pkgs/by-name/cs/csv-tui/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-wgeVcX0zSXffAuvKw2eKXC846WlC8F9UGMoxP3IXoLE=";
> +
> +  meta = with lib; {
> +    description = "A terminal based csv editor which is designed to be not a ram hog like standard csv editors, but more useful than other text editors";
> +    homepage = "https://github.com/nathangavin/csv-tui";
> +    license = licenses.unfree;

Agh, sorry I missed too many small details when checking the derivation.
