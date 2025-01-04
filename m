From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lipo-go: init at 0.9.3
Date: Sat, 04 Jan 2025 22:26:55 +0000
Message-ID: <368367.rc1903161445@nixpkgs.nixlore.dev>
In-Reply-To: <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
References: <368367@nixpkgs.nixlore.dev> <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368367#discussion_r1903161445
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lipo-go/package.nix b/pkgs/by-name/li/lipo-go/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ast-grep,
> +  testers,
> +  lipo-go,
> +}:
> +buildGoModule rec {
> +  pname = "lipo-go";
> +  version = "0.9.3";
> +  src = fetchFromGitHub {

```suggestion
  version = "0.9.3";

  src = fetchFromGitHub {
```

I don't know if this falls in the category of nit-picks, but most derivations include more blank lines.
