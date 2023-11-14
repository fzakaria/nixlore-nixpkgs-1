From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gekko: init at 1.0.6
Date: Tue, 14 Nov 2023 18:15:59 +0000
Message-ID: <267470.rc1393042934@nixpkgs.nixlore.dev>
In-Reply-To: <267470.patch.5ed7ebe4849a@nixpkgs.nixlore.dev>
References: <267470@nixpkgs.nixlore.dev> <267470.patch.5ed7ebe4849a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267470#discussion_r1393042934
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gekko/default.nix b/pkgs/development/python-modules/gekko/default.nix
> @@ -0,0 +1,26 @@
> +{

This should live in `pkgs/development/python-modules` instead.
