From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.telepath: 0.3 -> 0.3.1
Date: Thu, 22 Feb 2024 20:09:35 +0000
Message-ID: <289714.rc1499880568@nixpkgs.nixlore.dev>
In-Reply-To: <289714.patch.a3f49e09c483@nixpkgs.nixlore.dev>
References: <289714@nixpkgs.nixlore.dev> <289714.patch.a3f49e09c483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289714#discussion_r1499880568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telepath/default.nix b/pkgs/development/python-modules/telepath/default.nix
> @@ -7,14 +7,16 @@
> [...]
>    src = fetchFromGitHub {
>      repo = "telepath";
>      owner = "wagtail";
> -    rev = "v${version}";
> -    sha256 = "sha256-kfEAYCXbK0HTf1Gut/APkpw2krMa6C6mU/dJ0dsqzS0=";
> +    # Replace by v${version} once the release has been tagged
> +    # See https://github.com/wagtail/telepath/issues/14
> +    rev = "71cff64165336e82c0f8c92bfc238b9dcb52d96d";

```suggestion
    rev = "v${version}";
```
