From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Thu, 31 Oct 2024 14:28:08 +0000
Message-ID: <351933.rc1824575305@nixpkgs.nixlore.dev>
In-Reply-To: <351933.patch.3783c146cc14@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.patch.3783c146cc14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1824575305
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/marytts.nix b/nixos/tests/marytts.nix
> @@ -0,0 +1,74 @@
> [...]
> +          ];
> +
> +          userDictionaries = [
> +            (pkgs.writeTextFile {
> +              name = "userdict-en_US.txt";
> +              destination = "/userdict-en_US.txt";
> +              text = ''
> +                amogus | @ - ' m @U - g @ s

![image](https://github.com/user-attachments/assets/4baadd5d-4938-4147-880b-095612eea4aa)
