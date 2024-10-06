From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Simpler windows dual booting
Date: Sun, 06 Oct 2024 21:13:51 +0000
Message-ID: <344327.rc1789254694@nixpkgs.nixlore.dev>
In-Reply-To: <344327.patch.73011ba96fe6@nixpkgs.nixlore.dev>
References: <344327@nixpkgs.nixlore.dev> <344327.patch.73011ba96fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344327#discussion_r1789254694
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -349,6 +380,82 @@ in {
> [...]
> +        a menu entry for each installation manually.
> +
> +        The attribute name is the title of the menu entry.
> +      '';
> +      example = literalExpression ''
> +        {
> +          "Windows 10".efiDeviceHandle = "HD0c3";
> +          "Windows 11... Are you sure about this?" = {

Maybe this should be more neutral, considering Windows 10 is going to go EOL next year (regular) / in two years (LTS)
