From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: init at 1.9.1
Date: Tue, 01 Apr 2025 21:51:55 +0000
Message-ID: <395287.rc2023725365@nixpkgs.nixlore.dev>
In-Reply-To: <395287.patch.3f4333a98a40@nixpkgs.nixlore.dev>
References: <395287@nixpkgs.nixlore.dev> <395287.patch.3f4333a98a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395287#discussion_r2023725365
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ormsgpack/default.nix b/pkgs/development/python-modules/ormsgpack/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "ormsgpack"
> +  ];
> +
> +  meta = {
> +    description = "Msgpack serialization/deserialization library for Python, written in Rust using PyO3. Reboot of orjson. msgpack.org[Python";

```suggestion
    description = "Msgpack serialization/deserialization library for Python, written in Rust using PyO3. Reboot of orjson";
```
