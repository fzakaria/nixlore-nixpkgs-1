From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fmt_8: drop
Date: Wed, 13 Nov 2024 05:12:24 +0000
Message-ID: <355554.rc1839412149@nixpkgs.nixlore.dev>
In-Reply-To: <355554.patch.420518375ea1@nixpkgs.nixlore.dev>
References: <355554@nixpkgs.nixlore.dev> <355554.patch.420518375ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355554#discussion_r1839412149
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/edencommon/default.nix b/pkgs/development/libraries/edencommon/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      glog
>      folly
> -    fmt_8
> +    fmt_9

```suggestion
    folly.fmt
```

maybe too gross but `folly` has fmt and boost in pass thru. used by `fb303` but perhaps should be used by the whole fb ecosystem.
