From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Brother MFC-L3730CDN printer drivers
Date: Tue, 24 Feb 2026 03:29:18 +0000
Message-ID: <397977.rc2844290097@nixpkgs.nixlore.dev>
In-Reply-To: <397977.patch.496f3f907696@nixpkgs.nixlore.dev>
References: <397977@nixpkgs.nixlore.dev> <397977.patch.496f3f907696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397977#discussion_r2844290097
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfcl3730cdn/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3730cdn/default.nix
> @@ -0,0 +1,116 @@
> +{

Welcome to nixpkgs!

The package should reside in pkgs/by-name.

I see convention (or common pattern) for this kind of driver is to put them into `pkgs/by-name/cu/cups-brother-<model>`

Examples:
[cups-brother-dcpl3550cdw/package.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cu/cups-brother-dcpl3550cdw/package.nix)
[cups-brother-dcpt310/package.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cu/cups-brother-dcpt310/package.nix)
