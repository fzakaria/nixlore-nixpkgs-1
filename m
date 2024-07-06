From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {audacious, audacious-plugins}: 4.3.1 -> 4.4, port to qt6
Date: Sat, 06 Jul 2024 09:50:22 +0000
Message-ID: <324857.rc1667340377@nixpkgs.nixlore.dev>
In-Reply-To: <324857.patch.ffd8cb921747@nixpkgs.nixlore.dev>
References: <324857@nixpkgs.nixlore.dev> <324857.patch.ffd8cb921747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324857#discussion_r1667340377
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -108,6 +108,7 @@ mapAliases ({
>    atom-beta = throw "'atom-beta' has been removed because discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
>    atomEnv = throw "'atomEnv' has been removed because 'atom' is discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
>    atomPackages = throw "'atomPackages' has been removed because 'atom' is discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
> +  audaciousQt5 = throw "'audaciousQt5' has been renamed to/replaced by 'audacious', since qt5 version has been removed"; # Added 2024-07-06

```suggestion
  audaciousQt5 = throw "'audaciousQt5' has been removed, since audacious is built with Qt 6 now"; # Added 2024-07-06
```
