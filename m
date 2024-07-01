From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Filius - Computer Network Simulator.
Date: Mon, 01 Jul 2024 18:49:00 +0000
Message-ID: <318005.rc1661423608@nixpkgs.nixlore.dev>
In-Reply-To: <318005@nixpkgs.nixlore.dev>
References: <318005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318005#discussion_r1661423608
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +      name = "Filius";
> +      desktopName = "Filius";
> +      genericName = "Computer Network Simulator";
> +      comment = "A Computer Network Simulator for Secondary Schools";
> +      icon = "filius";
> +      exec = "filius";
> +      terminal = false;
> +      mimeTypes = [ "application/filius-project" ];

the mimetype listed here but you're not installing the mimetype file (can be found at /src/deb/application-filius-project.xml in the gitlab repo e.g.)
