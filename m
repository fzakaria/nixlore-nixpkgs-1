From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] saunafs: init at 4.0.1
Date: Tue, 26 Mar 2024 08:50:09 +0000
Message-ID: <297811.rc1538808671@nixpkgs.nixlore.dev>
In-Reply-To: <297811.patch.3d9749f88bcc@nixpkgs.nixlore.dev>
References: <297811@nixpkgs.nixlore.dev> <297811.patch.3d9749f88bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297811#discussion_r1538808671
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    changelog = "https://github.com/leil-io/saunafs/blob/${src.rev}/NEWS";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [
> +      _0x4A6F
> +      cheriimoya
> +    ];
> +    mainProgram = "saunafs";
> +    platforms = platforms.all;

Unlikely, I don't think FUSE runs on Darwin
