From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Frida-tools update + frida-python update
Date: Sun, 05 Jan 2025 11:52:44 +0000
Message-ID: <362462.rc1903254731@nixpkgs.nixlore.dev>
In-Reply-To: <362462.rc1903253016@nixpkgs.nixlore.dev>
References: <362462@nixpkgs.nixlore.dev> <362462.rc1903253016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362462#discussion_r1903254731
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

Confirmed the websockets error.

The commit message doesn't fit the commit's contents. The commit we are talking about **only** adds the websocket dependency (and does minor formatting). All the pypi stuff is in the other commit, so shouldn't be in that commit message at all.
