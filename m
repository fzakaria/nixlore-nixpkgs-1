From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-blackbox-explorer: init at 7.0.1
Date: Thu, 14 Nov 2024 17:58:04 +0000
Message-ID: <310813.rc1842668212@nixpkgs.nixlore.dev>
In-Reply-To: <310813.patch.635d845da325@nixpkgs.nixlore.dev>
References: <310813@nixpkgs.nixlore.dev> <310813.patch.635d845da325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310813#discussion_r1842668212
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inav-blackbox-explorer/package.nix b/pkgs/by-name/in/inav-blackbox-explorer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    icon = pname;
> +    comment = "INAV blackbox explorer";
> +    desktopName = "INAV blackbox explorer";
> +    genericName = "INAV blackbox explorer";
> +  };
> +
> +  meta = {
> +    description = "The INAV blackbox explorer";

`description` should not be the program name repeated.
