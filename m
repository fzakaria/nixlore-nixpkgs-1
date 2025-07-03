From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Thu, 03 Jul 2025 19:49:16 +0000
Message-ID: <420566.rc2183643722@nixpkgs.nixlore.dev>
In-Reply-To: <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev> <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#discussion_r2183643722
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    pytest-trio
> +    pytest-asyncio
> +  ];
> +  pythonImportsCheck = [
> +    "pynng"
> +  ];
> +  meta = {
> +    description = "Python bindings for Nanomsg Next Generation.";

No ending `.` in description as documented in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes.
