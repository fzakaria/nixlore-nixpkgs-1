From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andromeda-gtk-theme: init at version 0-unstable-2024-03-04
Date: Sat, 09 Mar 2024 07:13:58 +0000
Message-ID: <294436.rc1518502631@nixpkgs.nixlore.dev>
In-Reply-To: <294436.patch.30baa5a96a54@nixpkgs.nixlore.dev>
References: <294436@nixpkgs.nixlore.dev> <294436.patch.30baa5a96a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294436#discussion_r1518502631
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

```suggestion
  };

  propagatedUserEnvPkgs = [
    gtk-engine-murrine
  ];
```
Don't know if this is needed since I can't find anything about it in [the manual](https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-packaging). A lot of packages use it though.
