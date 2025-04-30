From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Wed, 30 Apr 2025 01:19:44 +0000
Message-ID: <309327.rc2067705885@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2067705885
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/unwrapped.nix b/pkgs/by-name/ol/olympus/unwrapped.nix
> @@ -0,0 +1,106 @@
> [...]
> +    ];
> +
> +  pname = "olympus";
> +  phome = "$out/lib/${pname}";
> +  # The following variables are to be updated by the update script.
> +  version = "25.02.07.01";
> +  buildId = "4624"; # IMPORTANT: This line is matched with regex in update.sh.
> +  rev = "f4cd9dc973e68dc9b6c043941d5ab57f93b63ac4";

Please run the update script to update the version. The latest version right now is 25.04.20.01.
