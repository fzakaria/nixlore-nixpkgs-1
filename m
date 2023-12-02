From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Sat, 02 Dec 2023 20:13:37 +0000
Message-ID: <271023.rc1412864069@nixpkgs.nixlore.dev>
In-Reply-To: <271023.rc1412143646@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.rc1412143646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1412864069
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywalfox-native/package.nix b/pkgs/by-name/py/pywalfox-native/package.nix
> @@ -0,0 +1,22 @@
> +{ lib, python3, fetchPypi }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +    pname = "pywalfox-native";

@AndersonTorres I've created the fixup PR #271681. I was, however, confused at first that ofborg fails with 

`error: cannot coerce a Boolean to a string`

but it seems that this happens to every PR that isnt an init or update? Atleast from what I see in other PRs. The same output happens for `nixpkgs-review pr 271681`. Hopefully this is normal behaviour I guess.
