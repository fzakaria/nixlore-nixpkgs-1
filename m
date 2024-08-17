From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csv-tui: init at 1.1
Date: Sat, 17 Aug 2024 15:20:20 +0000
Message-ID: <334839.rc1720791435@nixpkgs.nixlore.dev>
In-Reply-To: <334839.patch.f55abc85a92d@nixpkgs.nixlore.dev>
References: <334839@nixpkgs.nixlore.dev> <334839.patch.f55abc85a92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334839#discussion_r1720791435
X-GitHub-Login: donovanglover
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

Ask upstream to license this software so we can redistribute it. See: https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
