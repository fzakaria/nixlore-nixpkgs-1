From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] maintainers: add ryan4yin
Date: Sun, 22 Jun 2025 06:15:17 +0000
Message-ID: <418916.rc2160234013@nixpkgs.nixlore.dev>
In-Reply-To: <418916.patch.820b64b4f351@nixpkgs.nixlore.dev>
References: <418916@nixpkgs.nixlore.dev> <418916.patch.820b64b4f351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418916#discussion_r2160234013
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraformer/package.nix b/pkgs/by-name/te/terraformer/package.nix
> @@ -24,6 +24,6 @@ buildGoModule rec {
>      mainProgram = "terraformer";
>      homepage = "https://github.com/GoogleCloudPlatform/terraformer";
>      license = licenses.asl20;
> -    maintainers = [ ];
> +    maintainers = [ ryan4yin ];

```suggestion
    maintainers = with maintainers; [ ryan4yin ];
```
