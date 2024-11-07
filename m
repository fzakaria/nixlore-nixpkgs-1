From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Thu, 07 Nov 2024 08:28:49 +0000
Message-ID: <354161.rc1832250486@nixpkgs.nixlore.dev>
In-Reply-To: <354161.patch.93a01b05975a@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.patch.93a01b05975a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1832250486
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  pluginsdk = fetchzip {
> +    url = "https://files.teamspeak-services.com/releases/sdk/3.3.1/ts_sdk_3.3.1.zip";
> +    hash = "sha256-wx4pBZHpFPoNvEe4xYE80KnXGVda9XcX35ho4R8QxrQ=";
> +  };
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "teamspeak-client";

```suggestion
  pname = "teamspeak3";
```
