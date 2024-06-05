From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: erlang_25 -> erlang_27
Date: Wed, 05 Jun 2024 01:12:42 +0000
Message-ID: <316795.rc1626799379@nixpkgs.nixlore.dev>
In-Reply-To: <316795.patch.4fa5d74a792c@nixpkgs.nixlore.dev>
References: <316795@nixpkgs.nixlore.dev> <316795.patch.4fa5d74a792c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316795#discussion_r1626799379
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -94,6 +100,7 @@ in
>    packages = {
>      erlang = self.packages.${self.latestVersion};
>  
> +    erlang_27 = self.packagesWith self.interpreters.erlang_27;

This part was indeed missing.
I've added it to #317311

Our PRs are conflicting. Sorry I did not see your PR before I proposed mine. Sorry for messing your PR.

I suggest you to rebase over #317311 .
