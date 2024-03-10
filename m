From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sophus: init at 1.22.10
Date: Sun, 10 Mar 2024 16:13:13 +0000
Message-ID: <294742.rc1518889259@nixpkgs.nixlore.dev>
In-Reply-To: <294742.patch.da353f4aa04a@nixpkgs.nixlore.dev>
References: <294742@nixpkgs.nixlore.dev> <294742.patch.da353f4aa04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294742#discussion_r1518889259
X-GitHub-Login: sikmir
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

```suggestion
```
It's a library.
