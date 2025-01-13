From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.librem-ec-acpi: init
Date: Mon, 13 Jan 2025 12:35:59 +0000
Message-ID: <352070.rc1913125753@nixpkgs.nixlore.dev>
In-Reply-To: <352070.patch.12979d129e68@nixpkgs.nixlore.dev>
References: <352070@nixpkgs.nixlore.dev> <352070.patch.12979d129e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352070#discussion_r1913125753
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -21234,6 +21234,11 @@
>      githubId = 80012;
>      name = "Simon Jagoe";
>    };
> +  sjamaan = {

This needs to be a separate commit.
