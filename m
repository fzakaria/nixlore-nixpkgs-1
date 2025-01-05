From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.taichi: init at 1.7.3
Date: Sun, 05 Jan 2025 02:26:50 +0000
Message-ID: <370780.rc1903183755@nixpkgs.nixlore.dev>
In-Reply-To: <370780.rc1903116855@nixpkgs.nixlore.dev>
References: <370780@nixpkgs.nixlore.dev> <370780.rc1903116855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370780#discussion_r1903183755
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taichi/default.nix b/pkgs/development/python-modules/taichi/default.nix
> @@ -0,0 +1,250 @@
> [...]
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ arunoruto ];
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
> +    mainProgram = "ti";

Thanks for the tip! Didn't know about this :)
