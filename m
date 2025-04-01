From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: init at 1.9.1
Date: Tue, 01 Apr 2025 21:47:29 +0000
Message-ID: <395287.rc2023721118@nixpkgs.nixlore.dev>
In-Reply-To: <395287.rc2023669613@nixpkgs.nixlore.dev>
References: <395287@nixpkgs.nixlore.dev> <395287.rc2023669613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395287#discussion_r2023721118
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ormsgpack/default.nix b/pkgs/development/python-modules/ormsgpack/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pythonImportsCheck = [
> +    "ormsgpack"
> +  ];
> +
> +  meta = {
> +    description = "Fast msgpack serialization library for Python derived from orjson";
> +    homepage = "https://github.com/aviramha/ormsgpack/releases/tag/1.9.1";
> +    changelog = "https://github.com/aviramha/ormsgpack/blob/${src.rev}/CHANGELOG.md";

Fixed.
