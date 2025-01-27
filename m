From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Mon, 27 Jan 2025 13:13:03 +0000
Message-ID: <308720.rc1930507803@nixpkgs.nixlore.dev>
In-Reply-To: <308720.patch.0fb375753829@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev> <308720.patch.0fb375753829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#discussion_r1930507803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixivfe/package.nix b/pkgs/by-name/pi/pixivfe/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "pixivfe";
> +  version = "2.11";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "VnPower";
> +    repo = "PixivFE";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
you maybe need to rebase on master for this to work
