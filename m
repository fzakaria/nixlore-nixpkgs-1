From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.librem-ec-acpi: init
Date: Tue, 28 Jan 2025 13:55:26 +0000
Message-ID: <352070.rc1932211850@nixpkgs.nixlore.dev>
In-Reply-To: <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
References: <352070@nixpkgs.nixlore.dev> <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352070#discussion_r1932211850
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://source.puri.sm/nicole.faerber/librem-ec-acpi-dkms";
> +    maintainers = [ maintainers.sjamaan ];
> +    license = lib.licenses.gpl2Only;
> +    description = "Kernel module for the Purism Librem EC ACPI DKMS";
> +    platforms = platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```
The hardware is only made for x86
