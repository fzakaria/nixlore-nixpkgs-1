From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rake: 13.0.6 -> 13.1.0
Date: Sun, 14 Jan 2024 15:10:10 +0000
Message-ID: <280745.rc1451750700@nixpkgs.nixlore.dev>
In-Reply-To: <280745.patch.31cdc4275164@nixpkgs.nixlore.dev>
References: <280745@nixpkgs.nixlore.dev> <280745.patch.31cdc4275164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280745#discussion_r1451750700
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rake/gemset.nix b/pkgs/development/tools/build-managers/rake/gemset.nix
> @@ -4,9 +4,9 @@
>      platforms = [];
>      source = {
>        remotes = ["https://rubygems.org"];
> -      sha256 = "15whn7p9nrkxangbs9hh75q585yfn66lv0v2mhj6q6dl6x8bzr2w";
> +      sha256 = "1ilr853hawi09626axx0mps4rkkmxcs54mapz9jnqvpnlwd3wsmy";

```suggestion
      hash = "1ilr853hawi09626axx0mps4rkkmxcs54mapz9jnqvpnlwd3wsmy";
```
