From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.librem-ec-acpi: init
Date: Sun, 05 Jan 2025 22:04:57 +0000
Message-ID: <352070.rc1903347938@nixpkgs.nixlore.dev>
In-Reply-To: <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
References: <352070@nixpkgs.nixlore.dev> <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352070#discussion_r1903347938
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  patches = [ ./Makefile.patch ];
> +
> +  meta = with lib; {
> +    homepage = "https://source.puri.sm/nicole.faerber/librem-ec-acpi-dkms";
> +    maintainers = [ maintainers.sjamaan ];
> +    license = lib.licenses.gpl2;

`lib.licenses.gpl2` is deprecated; this should be `lib.licenses.gpl2Only`.
