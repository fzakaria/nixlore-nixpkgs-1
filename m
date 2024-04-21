From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink-tool: init at 0-unstable-2020-06-10
Date: Sun, 21 Apr 2024 11:47:07 +0000
Message-ID: <262387.rc1573724513@nixpkgs.nixlore.dev>
In-Reply-To: <262387.rc1369648591@nixpkgs.nixlore.dev>
References: <262387@nixpkgs.nixlore.dev> <262387.rc1369648591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262387#discussion_r1573724513
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink-tool/default.nix b/pkgs/development/tools/misc/stlink-tool/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    runHook preInstall
> +    install -D stlink-tool $out/bin/stlink-tool
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib;
> +    {
> +      description = "libusb tool for flashing chinese ST-Link dongles";

Unfortunately only the repo, adding it
