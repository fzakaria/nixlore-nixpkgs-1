From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspeedcube: init at 1.0.6
Date: Sat, 27 Apr 2024 15:43:32 +0000
Message-ID: <307226.rc1581849351@nixpkgs.nixlore.dev>
In-Reply-To: <307226.r2026668521@nixpkgs.nixlore.dev>
References: <307226@nixpkgs.nixlore.dev> <307226.r2026668521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307226#discussion_r1581849351
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hyperspeedcube/default.nix b/pkgs/games/hyperspeedcube/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      Hyperspeedcube is a modern, beginner-friendly 3D and 4D Rubik's cube
> +      simulator with customizable mouse and keyboard controls and advanced
> +      features for speedsolving. It's been used to break numerous speedsolving
> +      records and runs on all major operating systems plus the web.'';
> +    homepage    = "https://ajfarkas.dev/hyperspeedcube/";
> +    license     = licenses.cc-by-nc-sa-40;
> +    maintainers = [ maintainers.omnipotententity ];
> +    platforms   = [ "x86_64-linux" ];

```suggestion
    homepage = "https://ajfarkas.dev/hyperspeedcube/";
    license = lib.licenses.cc-by-nc-sa-40;
    maintainers = [ lib.maintainers.omnipotententity ];
    platforms = [ "x86_64-linux" ];
```
