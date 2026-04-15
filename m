From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 15 Apr 2026 19:57:00 +0000
Message-ID: <424464.rc3089019303@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.9b42026d7d06@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.9b42026d7d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3089019303
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix b/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildNavidromePlugin rec {
> +  pname = "discord-rich-presence-plugin";
> +  version = "1.0.0";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "navidrome";
> +    repo = "discord-rich-presence-plugin";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
