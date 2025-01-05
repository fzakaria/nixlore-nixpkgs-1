From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Frida-tools update + frida-python update
Date: Sun, 05 Jan 2025 11:42:04 +0000
Message-ID: <362462.rc1903253016@nixpkgs.nixlore.dev>
In-Reply-To: <362462.patch.b13a12ef3a8a@nixpkgs.nixlore.dev>
References: <362462@nixpkgs.nixlore.dev> <362462.patch.b13a12ef3a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362462#discussion_r1903253016
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frida-tools/package.nix b/pkgs/by-name/fr/frida-tools/package.nix
> @@ -14,6 +18,7 @@ python3Packages.buildPythonApplication rec {
>      prompt-toolkit
>      colorama
>      frida-python
> +    websockets

Just looking at the frida-tools commit right now. `frida-tools` has already been updated, so the commit message is not correct anymore.

You added websockets as a propagatedBuildInput. Can you give me a simple to confirm test that fails without this and passes with? What do I need to do to confirm this change?

Or does this only come up after frida-python is fixed?
