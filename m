From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.swh-export: init at 1.8.0
Date: Wed, 02 Apr 2025 21:06:48 +0000
Message-ID: <395541.rc2025602051@nixpkgs.nixlore.dev>
In-Reply-To: <395541.patch.658620f2f332@nixpkgs.nixlore.dev>
References: <395541@nixpkgs.nixlore.dev> <395541.patch.658620f2f332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395541#discussion_r2025602051
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyorc/default.nix b/pkgs/development/python-modules/pyorc/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pkgs.apache-orc
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/noirello/pyorc/blob/${src.rev}/CHANGELOG.rst";

```suggestion
    changelog = "https://github.com/noirello/pyorc/blob/v${version}/CHANGELOG.rst";
```
