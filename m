From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hawkmoth: init at version 0.21.0
Date: Thu, 06 Mar 2025 19:22:56 +0000
Message-ID: <385824.rc1983931148@nixpkgs.nixlore.dev>
In-Reply-To: <385824.rc1976465064@nixpkgs.nixlore.dev>
References: <385824@nixpkgs.nixlore.dev> <385824.rc1976465064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385824#discussion_r1983931148
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hawkmoth/default.nix b/pkgs/development/python-modules/hawkmoth/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-NxjSUg/ZznuAKItzbc/sInZGbQxJLXy0HLyCLxLK8yo=";
> +  };

Switched to github.
