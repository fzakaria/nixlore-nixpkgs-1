From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.standard-mailcap: init at 3.13.0
Date: Sun, 15 Dec 2024 22:16:35 +0000
Message-ID: <365443.rc1885903914@nixpkgs.nixlore.dev>
In-Reply-To: <365443.rc1885899987@nixpkgs.nixlore.dev>
References: <365443@nixpkgs.nixlore.dev> <365443.rc1885899987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365443#discussion_r1885903914
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15335,6 +15335,8 @@ self: super: with self; {
>  
>    stamina = callPackage ../development/python-modules/stamina { };
>  
> +  standard-mailcap = callPackage ../development/python-modules/standard-mailcap { };

I have `disabled = pythonOlder "3.13";` in the call to `buildPythonPackage`. Which one is preferred or should I put both?
