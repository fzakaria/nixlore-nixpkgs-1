From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yanic: init at 1.5.0
Date: Thu, 25 Jan 2024 07:28:31 +0000
Message-ID: <283528.rc1465942879@nixpkgs.nixlore.dev>
In-Reply-To: <283528.patch.a83e82c4e9b0@nixpkgs.nixlore.dev>
References: <283528@nixpkgs.nixlore.dev> <283528.patch.a83e82c4e9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283528#discussion_r1465942879
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorHash = "sha256-D9V53/+C/+iv1U4kVrYWzJ8iD0MA1QcR8f5ifejFhLo=";
> +
> +  meta = with lib; {
> +    description = "A tool to collect and aggregate respondd data";
> +    homepage = "https://github.com/FreifunkBremen/yanic";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ herbetom ];

```suggestion
    maintainers = with maintainers; [ herbetom ];
    mainProgram = "yanic";
```
