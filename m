From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dirsearch: init at 0.4.3
Date: Thu, 05 Dec 2024 08:02:32 +0000
Message-ID: <350550.rc1870855948@nixpkgs.nixlore.dev>
In-Reply-To: <350550.patch.2367be910aab@nixpkgs.nixlore.dev>
References: <350550@nixpkgs.nixlore.dev> <350550.patch.2367be910aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350550#discussion_r1870855948
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    mv $dirsearchpath/{lib,dirsearch}
> +    cp $src/{dirsearch,__init__}.py $dirsearchpath/dirsearch
> +    cp -r $src/db $dirsearchpath/dirsearch
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/maurosoria/dirsearch/releases/tag/${version}";
> +    description = "command-line tool for brute-forcing directories and files in webservers, AKA a web path scanner";

```suggestion
    description = "Command-line tool for brute-forcing directories and files in webservers, AKA a web path scanner";
```
