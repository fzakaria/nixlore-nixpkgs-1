From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayim: init at 1.1.0
Date: Fri, 15 Dec 2023 11:44:38 +0000
Message-ID: <274138.rc1427883548@nixpkgs.nixlore.dev>
In-Reply-To: <274138.patch.245ec77ccf1b@nixpkgs.nixlore.dev>
References: <274138@nixpkgs.nixlore.dev> <274138.patch.245ec77ccf1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274138#discussion_r1427883548
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mayim/default.nix b/pkgs/development/python-modules/mayim/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    sqlite = [
> +      aiosqlite
> +    ];
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest

```suggestion
```
`pytest` is already included in `pytestCheckHook`.
