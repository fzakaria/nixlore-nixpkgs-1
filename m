From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Tue, 03 Dec 2024 20:35:31 +0000
Message-ID: <359718.rc1868335315@nixpkgs.nixlore.dev>
In-Reply-To: <359718.rc1864105576@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.rc1864105576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1868335315
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyright/default.nix b/pkgs/development/python-modules/pyright/default.nix
> @@ -0,0 +1,54 @@
> +{

You also need to remove it as a dependency
