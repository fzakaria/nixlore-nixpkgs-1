From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add shellstorm qt
Date: Sun, 10 Nov 2024 19:43:51 +0000
Message-ID: <330121.rc1835768062@nixpkgs.nixlore.dev>
In-Reply-To: <330121.patch.283b20e6ec16@nixpkgs.nixlore.dev>
References: <330121@nixpkgs.nixlore.dev> <330121.patch.283b20e6ec16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330121#discussion_r1835768062
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shellstorm-qt/package.nix b/pkgs/by-name/sh/shellstorm-qt/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  qt6,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "shellstorm-qt";
> +  version = "1.0";

```suggestion
  version = "0-unstable-YYYY-MM-DD";
```
where that is the date of the last commit.
