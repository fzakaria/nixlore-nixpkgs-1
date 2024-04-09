From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.9.3 -> 5.0.1
Date: Tue, 09 Apr 2024 17:38:18 +0000
Message-ID: <301553.rc1558068159@nixpkgs.nixlore.dev>
In-Reply-To: <301553.rc1558053249@nixpkgs.nixlore.dev>
References: <301553@nixpkgs.nixlore.dev> <301553.rc1558053249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301553#discussion_r1558068159
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/hardcode-paths.patch b/pkgs/applications/virtualization/podman/hardcode-paths.patch
> @@ -0,0 +1,109 @@
> [...]
> ++			"@gvisor@/bin/runsc",
> + 		},
> + 		"youki": {
> +-			"/usr/local/bin/youki",
> +-			"/usr/bin/youki",
> +-			"/bin/youki",
> +-			"/run/current-system/sw/bin/youki",
> ++			"@youki@/bin/youki",

Do you mean `/run/current-system`?

I think it would be good to have this package usable outside of NixOS, but even on NixOS, it would be useful to be able to use a specific version of a dependency.
