From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyeda2kicad: init at 0.8.0
Date: Wed, 30 Oct 2024 10:40:28 +0000
Message-ID: <349429.rc1822342526@nixpkgs.nixlore.dev>
In-Reply-To: <349429.patch.eee259d67086@nixpkgs.nixlore.dev>
References: <349429@nixpkgs.nixlore.dev> <349429.patch.eee259d67086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349429#discussion_r1822342526
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easyeda2kicad/package.nix b/pkgs/by-name/ea/easyeda2kicad/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  python3Packages,
> +  pythonPackages,

You should probably refer to `fetchPypi` by directly including it here in the inputs, and remove `pythonPackages` which you don't need (it's for python2).
