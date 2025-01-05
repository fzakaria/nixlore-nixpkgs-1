From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.librem-ec-acpi: init
Date: Sun, 05 Jan 2025 22:15:18 +0000
Message-ID: <352070.rc1903349367@nixpkgs.nixlore.dev>
In-Reply-To: <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
References: <352070@nixpkgs.nixlore.dev> <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352070#discussion_r1903349367
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "0.9.2-${kernel.version}";
> +
> +  src = fetchFromGitLab {
> +    domain = "source.puri.sm";
> +    owner = "nicole.faerber";
> +    repo = "librem-ec-acpi-dkms";
> +    rev = "cec8c0e8bf1532c9c605f60bb02a2ef0f98e5d77";
> +    sha256 = "gPb1/4UPbwjJiqtP27KKjiIKxIYEl2nlQACUAlxVEFU=";

Nit: per https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-fetchers-fetchurl-inputs it's generally preferred to provide this as a `hash` attribute.
