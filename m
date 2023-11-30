From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added rofi-blocks package
Date: Thu, 30 Nov 2023 20:03:42 +0000
Message-ID: <269086.rc1411203107@nixpkgs.nixlore.dev>
In-Reply-To: <269086.patch.ba139707c9be@nixpkgs.nixlore.dev>
References: <269086@nixpkgs.nixlore.dev> <269086.patch.ba139707c9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269086#discussion_r1411203107
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-blocks/default.nix b/pkgs/applications/misc/rofi-blocks/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "rofi-blocks";
> +  version = "unstable-2023-10-27";
> +
> +  src = fetchFromGitHub {
> +    owner = "OmarCastro";
> +    repo = "rofi-blocks";
> +    rev = "0a2ba561aa9a31586c0bc8203f8836a18a1f664e";
> +    sha256 = "sha256-U955hzd55xiV5XdQ18iUIwNLn2JrvuHsItgUSf6ww58=";

```suggestion
    hash = "sha256-U955hzd55xiV5XdQ18iUIwNLn2JrvuHsItgUSf6ww58=";
```
