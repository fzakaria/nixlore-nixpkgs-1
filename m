From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-gmessages: init at 0.5.2
Date: Thu, 12 Dec 2024 13:18:09 +0000
Message-ID: <362958.rc1882046527@nixpkgs.nixlore.dev>
In-Reply-To: <362958.patch.247f3f8da7db@nixpkgs.nixlore.dev>
References: <362958@nixpkgs.nixlore.dev> <362958.patch.247f3f8da7db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362958#discussion_r1882046527
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "mautrix-gmessages";
> +  version = "0.5.2";
> +  src = fetchFromGitHub {
> +    owner = "mautrix";
> +    repo = "gmessages";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
