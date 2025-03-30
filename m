From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 13:20:42 +0000
Message-ID: <394552.rc2020156137@nixpkgs.nixlore.dev>
In-Reply-To: <394552.rc2020138943@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.rc2020138943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020156137
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12772,6 +12772,8 @@ self: super: with self; {
>  
>    pyosohotwaterapi = callPackage ../development/python-modules/pyosohotwaterapi { };
>  
> +  pyotb = callPackage ../development/python-modules/pyotb { inherit python; };

> pyotb = callPackage ../development/python-modules/pyotb { };

But you suggested to remove `inherit python` 🤔 

So I'm just confused should I use `python` or `python3` ?
