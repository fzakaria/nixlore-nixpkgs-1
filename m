From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Thu, 23 Nov 2023 03:06:09 +0000
Message-ID: <269358.rc1402877042@nixpkgs.nixlore.dev>
In-Reply-To: <269358@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1402877042
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-common/package.nix b/pkgs/by-name/li/linien-common/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "linien-common";
> +  version = "0.8.0";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "linien-org";
> +    repo = "linien";
> +    rev = "master";

```suggestion
    rev = "v${version}";
```
