From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lprobe: init at 0.1.3
Date: Thu, 29 Aug 2024 06:55:26 +0000
Message-ID: <337174.rc1735666522@nixpkgs.nixlore.dev>
In-Reply-To: <337174.patch.3f5602bf9752@nixpkgs.nixlore.dev>
References: <337174@nixpkgs.nixlore.dev> <337174.patch.3f5602bf9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337174#discussion_r1735666522
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lp/lprobe/package.nix b/pkgs/by-name/lp/lprobe/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "lprobe";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "fivexl";
> +    repo = "lprobe";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-q7lH0aLgQNM4jrrrq2ua+pt4/VknxlzKzDH5J4MwjfA=";

```suggestion
    hash = "sha256-q7lH0aLgQNM4jrrrq2ua+pt4/VknxlzKzDH5J4MwjfA=";
```
