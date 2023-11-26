From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khard: 0.18.0 -> 0.19.0
Date: Sun, 26 Nov 2023 08:39:04 +0000
Message-ID: <269609.rc1405354918@nixpkgs.nixlore.dev>
In-Reply-To: <269609.patch.50cf210aeba6@nixpkgs.nixlore.dev>
References: <269609@nixpkgs.nixlore.dev> <269609.patch.50cf210aeba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269609#discussion_r1405354918
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
> @@ -15,6 +17,7 @@ python3.pkgs.buildPythonApplication rec {
>      sphinxHook

```suggestion
    setuptools
    sphinxHook
```
We set `pyproject = true` (`format = "pyproject"`), so setuptools is no longer included in nativeBuildInputs.
Could you please add it explicitly?
https://github.com/lucc/khard/blob/8d841537b5cedc0817adcd49560978f3a546deb1/pyproject.toml#L46
