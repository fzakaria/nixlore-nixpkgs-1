From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andromeda-gtk-theme: init at version 0-unstable-2024-03-04
Date: Sat, 09 Mar 2024 12:18:44 +0000
Message-ID: <294436.rc1518564868@nixpkgs.nixlore.dev>
In-Reply-To: <294436.rc1518502631@nixpkgs.nixlore.dev>
References: <294436@nixpkgs.nixlore.dev> <294436.rc1518502631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294436#discussion_r1518564868
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/andromeda-gtk-theme/default.nix b/pkgs/data/themes/andromeda-gtk-theme/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "250751a";
> +
> +  src = fetchFromGitHub {
> +    owner = "EliverLara";
> +    repo = "Andromeda-gtk";
> +    rev = "250751a546dd0fa2e67eef86d957fbf993b61dfe";
> +    sha256 = "0k86c4jm7mw9b2rg7rmg0rbbklh2nw63v50j0rfgzn6nz27zs6kv";
> +  };

Should be good to include this since the theme includes a GTK2 variant with [`engine "murrine"`](https://github.com/EliverLara/Andromeda-gtk/blob/250751a546dd0fa2e67eef86d957fbf993b61dfe/gtk-2.0/main.rc#L2521-L2528)
