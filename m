From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chime: init at 0.7-unstable-2023-03-06
Date: Mon, 10 Mar 2025 07:56:19 +0000
Message-ID: <367491.rc1986770943@nixpkgs.nixlore.dev>
In-Reply-To: <367491.patch.a60d20ee7591@nixpkgs.nixlore.dev>
References: <367491@nixpkgs.nixlore.dev> <367491.patch.a60d20ee7591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367491#discussion_r1986770943
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chime/default.nix b/pkgs/development/python-modules/chime/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  poetry-core,
> +  stdenv,
> +  unstableGitUpdater,
> +}:
> +
> +buildPythonPackage {
> +  pname = "chime";
> +  version = "0-unstable-2023-03-06";

```suggestion
  version = "0.7-unstable-2023-03-06";
```
Last "release" was 0.7
