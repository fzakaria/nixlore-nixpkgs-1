From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Frida-tools update + frida-python update
Date: Sun, 05 Jan 2025 11:57:03 +0000
Message-ID: <362462.rc1903255616@nixpkgs.nixlore.dev>
In-Reply-To: <362462.rc1903253016@nixpkgs.nixlore.dev>
References: <362462@nixpkgs.nixlore.dev> <362462.rc1903253016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362462#discussion_r1903255616
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frida-tools/package.nix b/pkgs/by-name/fr/frida-tools/package.nix
> @@ -14,6 +18,7 @@ python3Packages.buildPythonApplication rec {
>      prompt-toolkit
>      colorama
>      frida-python
> +    websockets

Oh, sorry, it's been too long since I worked on this PR. New commit message should be better :)
