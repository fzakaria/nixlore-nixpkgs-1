From: "azmeuk" <azmeuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] canaille: 0.0.56 -> 0.0.57
Date: Fri, 03 Jan 2025 15:40:30 +0000
Message-ID: <370603.rc1901913710@nixpkgs.nixlore.dev>
In-Reply-To: <370603.patch.f1a5d50df06a@nixpkgs.nixlore.dev>
References: <370603@nixpkgs.nixlore.dev> <370603.patch.f1a5d50df06a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370603#discussion_r1901913710
X-GitHub-Login: azmeuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scim2-client/default.nix b/pkgs/development/python-modules/scim2-client/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    portpicker
> +    pytest-httpserver
> +    pytest-asyncio
> +    scim2-server
> +    werkzeug
> +  ] ++ optional-dependencies.httpx;
> +
> +  # Werkzeug returns 500, didn't deem it worth it to investigate

I am the maintainer of the python-scim collection too, so if you need help for this, let me know.
