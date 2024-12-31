From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ficsit-cli: init at 0.6.0, maintainers: add weirdrock
Date: Tue, 31 Dec 2024 19:26:15 +0000
Message-ID: <368980.rc1900243022@nixpkgs.nixlore.dev>
In-Reply-To: <368980.rc1899992185@nixpkgs.nixlore.dev>
References: <368980@nixpkgs.nixlore.dev> <368980.rc1899992185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368980#discussion_r1900243022
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {
> +  pname = "ficsit-cli";
> +  version = "0.6.0";
> +  commit = "5dc8bdbaf6e8d9b1bcd2895e389d9d072d454e15";

I'm confused, are you saying there's a way to get the commit from the tag?

I have it set here because the app needs it during build to fill in the version field
![2024-12-31-14:25:41](https://github.com/user-attachments/assets/9e77de72-f14a-4227-889a-4e7856811469)
