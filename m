From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-ansi: init at unstable-2024-09-01
Date: Sat, 29 Mar 2025 22:43:31 +0000
Message-ID: <379684.rc2019994165@nixpkgs.nixlore.dev>
In-Reply-To: <379684.rc2010846598@nixpkgs.nixlore.dev>
References: <379684@nixpkgs.nixlore.dev> <379684.rc2010846598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379684#discussion_r2019994165
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strip-ansi/package.nix b/pkgs/by-name/st/strip-ansi/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-kebx9OrAeh4c01VDUmlfTVn0EgFfzewiXjaQ3qtJrPY=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = lib.optionalString canRunStripAnsi ''

these are different: canExecute is the x86_64 can execute x86 thing, having an emulator is a broader definition
