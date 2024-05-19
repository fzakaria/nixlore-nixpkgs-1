From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stackblur-go: init at 1.1.0
Date: Sun, 19 May 2024 19:51:44 +0000
Message-ID: <309117.rc1606092783@nixpkgs.nixlore.dev>
In-Reply-To: <309117.rc1593943988@nixpkgs.nixlore.dev>
References: <309117@nixpkgs.nixlore.dev> <309117.rc1593943988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309117#discussion_r1606092783
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackblur-go/package.nix b/pkgs/by-name/st/stackblur-go/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A fast, almost Gaussian Blur implementation in Go";
> +    homepage = "https://github.com/esimov/stackblur-go";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ sodiboo ];
> +    mainProgram = "stackblur";
> +  };

I've implemented the suggested changes in a recent commit.
