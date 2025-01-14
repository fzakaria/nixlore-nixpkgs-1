From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandera: init at 0.20.4
Date: Tue, 14 Jan 2025 01:23:31 +0000
Message-ID: <354391.rc1914000037@nixpkgs.nixlore.dev>
In-Reply-To: <354391.patch.093faf756d38@nixpkgs.nixlore.dev>
References: <354391@nixpkgs.nixlore.dev> <354391.patch.093faf756d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354391#discussion_r1914000037
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  pname = "pandera";
> +  version = "0.20.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "unionai-oss";
> +    repo = "pandera";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
