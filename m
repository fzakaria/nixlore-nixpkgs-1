From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] humblebundle-downloader: init at 0.4.3
Date: Sun, 16 Feb 2025 22:15:23 +0000
Message-ID: <382653.rc1957427068@nixpkgs.nixlore.dev>
In-Reply-To: <382653.rc1957425208@nixpkgs.nixlore.dev>
References: <382653@nixpkgs.nixlore.dev> <382653.rc1957425208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382653#discussion_r1957427068
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/humblebundle-downloader/package.nix b/pkgs/by-name/hu/humblebundle-downloader/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    poetry-core
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    parsel
> +    requests
> +  ];
> +

`buildPythonApplication` already include an update script by default
