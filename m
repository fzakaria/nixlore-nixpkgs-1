From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-folder-size-exporter: init at 0.5.1
Date: Thu, 05 Sep 2024 14:22:39 +0000
Message-ID: <318540.rc1745643420@nixpkgs.nixlore.dev>
In-Reply-To: <318540.rc1742397555@nixpkgs.nixlore.dev>
References: <318540@nixpkgs.nixlore.dev> <318540.rc1742397555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318540#discussion_r1745643420
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-folder-size-exporter/package.nix b/pkgs/by-name/pr/prometheus-folder-size-exporter/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook
> +  ];
> +
> +  buildInputs = [
> +  ];

huh, thought I had tried it without it and ti didnt work.  
Works fine without as ye expected
