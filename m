From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-ansi: init at unstable-2024-09-01
Date: Mon, 24 Mar 2025 17:10:55 +0000
Message-ID: <379684.rc2010607965@nixpkgs.nixlore.dev>
In-Reply-To: <379684.rc2008957563@nixpkgs.nixlore.dev>
References: <379684@nixpkgs.nixlore.dev> <379684.rc2008957563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379684#discussion_r2010607965
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strip-ansi/package.nix b/pkgs/by-name/st/strip-ansi/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KSXGitHub";
> +    repo = "strip-ansi-cli";
> +    rev = "60dbdbc22b41f743c237cb75b11e72cf7884b792";
> +    hash = "sha256-FvozEjNWXE1XEIq/06JehES7LVKoWmzIoaB4fD1kUsY=";
> +  };
> +
> +  cargoHash = "sha256-FNtU3FqoFdHIQJNHhIR25zrhjEenj1okfHfVGvprph0=";

Updated with `useFetchCargoVendor` and regenerated the `cargoHash`.
