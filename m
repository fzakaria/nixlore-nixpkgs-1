From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 00:35:36 +0000
Message-ID: <336137.rc1724135371@nixpkgs.nixlore.dev>
In-Reply-To: <336137.r2248937670@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.r2248937670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724135371
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -425,27 +443,101 @@ def generate_nix(self, _plugins, _outfile: str):
> [...]
> +
> +        Note:
> +            Known bug: you have to use a deprecated name, instead of new one.
> +            This is because we resolve deprecations later and can't get new
> +            plugin URL before we request info about it.
> +
> +            Although, we could parse deprecated.json, but it's a whole bunch
> +            of spaghetti code, which I don't want to write.

Let's clean this up in some future PR. We shouldn't have to live like this 🧹
