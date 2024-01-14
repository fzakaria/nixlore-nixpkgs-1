From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 0.4.1 -> 0.4.2
Date: Sun, 14 Jan 2024 15:07:35 +0000
Message-ID: <280870.rc1451750248@nixpkgs.nixlore.dev>
In-Reply-To: <280870.patch.781b05613f11@nixpkgs.nixlore.dev>
References: <280870@nixpkgs.nixlore.dev> <280870.patch.781b05613f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280870#discussion_r1451750248
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>      owner = "pwmt";
>      repo = "girara";
>      rev = version;
> -    sha256 = "sha256-47ff7NBunVvYlCEQN/LwTRG33aButisVvdwxlh28LUM=";
> +    sha256 = "sha256-/9pj6gB46sKIilImDGdJ8H7UHip/z5ckZWZnJLw/0YU=";

```suggestion
    hash = "sha256-/9pj6gB46sKIilImDGdJ8H7UHip/z5ckZWZnJLw/0YU=";
```
