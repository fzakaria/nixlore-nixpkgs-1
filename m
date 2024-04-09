From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.9.3 -> 5.0.1
Date: Tue, 09 Apr 2024 17:24:46 +0000
Message-ID: <301553.rc1558053249@nixpkgs.nixlore.dev>
In-Reply-To: <301553.patch.f5b40ab6b5b3@nixpkgs.nixlore.dev>
References: <301553@nixpkgs.nixlore.dev> <301553.patch.f5b40ab6b5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301553#discussion_r1558053249
X-GitHub-Login: SuperSandro2000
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

Do we really need to patch this, if the nixos path is already one line above?
