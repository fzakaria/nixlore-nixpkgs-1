From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-on-whales: cleanup
Date: Sun, 09 Feb 2025 20:14:57 +0000
Message-ID: <380694.rc1948230393@nixpkgs.nixlore.dev>
In-Reply-To: <380694.rc1948229194@nixpkgs.nixlore.dev>
References: <380694@nixpkgs.nixlore.dev> <380694.rc1948229194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380694#discussion_r1948230393
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-on-whales/default.nix b/pkgs/development/python-modules/python-on-whales/default.nix
> @@ -37,12 +38,11 @@ buildPythonPackage rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "Docker client for Python, designed to be fun and intuitive";
>      homepage = "https://github.com/gabrieldemarmiesse/python-on-whales";
> -    changelog = "https://github.com/gabrieldemarmiesse/python-on-whales/releases/tag/${src.tag}";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ bcdarwin ];
> -    mainProgram = "python-on-whales";

~Ah, thanks, somehow I wasn't sure if it was mandatory for this case, but just checked [https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes](the manual) and it is.~ [disregard, didn't see the above]
