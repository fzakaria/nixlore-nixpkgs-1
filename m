From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catspeak: init at 0.4.0
Date: Thu, 08 May 2025 02:17:08 +0000
Message-ID: <404932.rc2078777897@nixpkgs.nixlore.dev>
In-Reply-To: <404932.patch.c98a2e11a96f@nixpkgs.nixlore.dev>
References: <404932@nixpkgs.nixlore.dev> <404932.patch.c98a2e11a96f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404932#discussion_r2078777897
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catspeak/package.nix b/pkgs/by-name/ca/catspeak/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-8PATds7OaD7/8FQ6XDKrCMdTcpZwi453UYq9dX/sSBk=";
> +
> +  meta = with lib; {
> +    description = "A cowsay like program of a speaking cat, written in rust.";
> +    homepage = "https://github.com/SchweGELBin/catspeak";
> +    changelog = "https://github.com/SchweGELBin/catspeak/blob/main/CHANGELOG.md";


```suggestion
    changelog = "https://github.com/SchweGELBin/catspeak/blob/v${version}/CHANGELOG.md";
```
