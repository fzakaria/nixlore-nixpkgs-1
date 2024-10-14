From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Mon, 14 Oct 2024 07:58:16 +0000
Message-ID: <299346.rc1798940282@nixpkgs.nixlore.dev>
In-Reply-To: <299346@nixpkgs.nixlore.dev>
References: <299346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299346#discussion_r1798940282
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cruft/default.nix b/pkgs/development/python-modules/cruft/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  nativeCheckInputs = [
> +    (pytestCheckHook.override { pytest = pytest_7; })

```suggestion
    pytest7CheckHook
```
