From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sophus: init at 1.22.10
Date: Sun, 10 Mar 2024 16:23:58 +0000
Message-ID: <294742.rc1518891152@nixpkgs.nixlore.dev>
In-Reply-To: <294742.rc1518889259@nixpkgs.nixlore.dev>
References: <294742@nixpkgs.nixlore.dev> <294742.rc1518889259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294742#discussion_r1518891152
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sophus/package.nix b/pkgs/by-name/so/sophus/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "C++ implementation of Lie Groups using Eigen";
> +    homepage = "https://github.com/strasdat/Sophus";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ locochoco acowley ];
> +    mainProgram = "sophus";

Forgot to remove that, thanks.
