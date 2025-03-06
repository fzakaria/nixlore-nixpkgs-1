From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Thu, 06 Mar 2025 18:26:39 +0000
Message-ID: <371906.rc1983860116@nixpkgs.nixlore.dev>
In-Reply-To: <371906.rc1983831274@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.rc1983831274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1983860116
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [
> +      FKouhai
> +    ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

I didnt know of this, thanks for that suggestion :)
