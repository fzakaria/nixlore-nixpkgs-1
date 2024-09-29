From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fix: use pyproject.toml specified version for dooit's textual
Date: Sun, 29 Sep 2024 04:01:06 +0000
Message-ID: <344344.rc1779900876@nixpkgs.nixlore.dev>
In-Reply-To: <344344.patch.7b14260daacb@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev> <344344.patch.7b14260daacb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344#discussion_r1779900876
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
> @@ -1,6 +1,7 @@
>  {
>    lib,
>    fetchFromGitHub,
> +  fetchPypi,

```suggestion
```
