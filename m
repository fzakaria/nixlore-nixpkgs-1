From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asahi-*: init
Date: Mon, 08 Apr 2024 15:33:29 +0000
Message-ID: <302205.rc1556048849@nixpkgs.nixlore.dev>
In-Reply-To: <302205.patch.9db507982c26@nixpkgs.nixlore.dev>
References: <302205@nixpkgs.nixlore.dev> <302205.patch.9db507982c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302205#discussion_r1556048849
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asahi-nvram/package.nix b/pkgs/by-name/as/asahi-nvram/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoDepsName = pname;
> +
> +  meta = with lib; {
> +    description = "A tool to read and write nvram variables on ARM Macs";
> +    homepage = "https://crates.io/crates/asahi-nvram";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lukaslihotzki ];
> +    mainProgram = "asahi-nvram";

```suggestion
    mainProgram = "asahi-nvram";
    platforms = ["aarch64-linux" ];
```
