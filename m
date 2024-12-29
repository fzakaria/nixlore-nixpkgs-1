From: "globule655" <globule655@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 14:34:27 +0000
Message-ID: <368924.rc1899142817@nixpkgs.nixlore.dev>
In-Reply-To: <368924.rc1899124737@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev> <368924.rc1899124737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#discussion_r1899142817
X-GitHub-Login: globule655
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/distroav/default.nix b/pkgs/applications/video/obs-studio/plugins/distroav/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "DistroAV";
> +    repo = "DistroAV";
> +    tag = "6.0.0";
> +    sha256 = "sha256-pr/5XCLo5fzergIQrYFC9o9K+KuP4leDk5/oRe5ct9Q=";
> +  };
> +
> +  patches = [ ./hardcode-ndi-path.patch ];

Good idea. It took me a while to figure it out myself :+1:
