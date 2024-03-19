From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] little_boxes: init at 1.10.0
Date: Tue, 19 Mar 2024 14:10:42 +0000
Message-ID: <296973.rc1530450233@nixpkgs.nixlore.dev>
In-Reply-To: <296973.patch.f92f91aa0b66@nixpkgs.nixlore.dev>
References: <296973@nixpkgs.nixlore.dev> <296973.patch.f92f91aa0b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296973#discussion_r1530450233
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    installManPage $extrasPath/little_boxes.1
> +    installShellCompletion --bash $extrasPath/little_boxes.bash
> +    installShellCompletion --fish $extrasPath/little_boxes.fish
> +    installShellCompletion --zsh $extrasPath/_little_boxes
> +  '';
> +
> +  passthru.tests.version = callPackage ./test-version.nix {};

Inline the test.
