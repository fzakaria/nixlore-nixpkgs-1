From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardinfo2: init at 2.2.4
Date: Wed, 13 Nov 2024 21:13:40 +0000
Message-ID: <330051.rc1841167666@nixpkgs.nixlore.dev>
In-Reply-To: <330051.patch.ddd7c5409948@nixpkgs.nixlore.dev>
References: <330051@nixpkgs.nixlore.dev> <330051.patch.ddd7c5409948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330051#discussion_r1841167666
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +stdenv.mkDerivation (finalAtrs: {
> +  pname = "hardinfo2";
> +  version = "2.2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "hardinfo2";
> +    repo = "hardinfo2";
> +    rev = "refs/tags/release-${finalAtrs.version}"; # features fixes for nixos

```suggestion
    rev = "refs/tags/release-${finalAtrs.version}";
```
