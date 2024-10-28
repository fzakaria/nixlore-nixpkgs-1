From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivyterm: init at 0-unstable-2024-10-23
Date: Mon, 28 Oct 2024 18:02:27 +0000
Message-ID: <350745.rc1819515481@nixpkgs.nixlore.dev>
In-Reply-To: <350745.patch.4eff05607cee@nixpkgs.nixlore.dev>
References: <350745@nixpkgs.nixlore.dev> <350745.patch.4eff05607cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350745#discussion_r1819515481
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivyterm/package.nix b/pkgs/by-name/iv/ivyterm/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  libadwaita,
> +  pango,
> +  vte-gtk4,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "ivyterm";
> +  version = "unstable-2024-10-23";

```suggestion
  version = "0-unstable-2024-10-23";
```
