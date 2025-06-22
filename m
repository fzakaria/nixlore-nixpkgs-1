From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] maintainers: add ryan4yin
Date: Sun, 22 Jun 2025 06:15:38 +0000
Message-ID: <418916.rc2160234056@nixpkgs.nixlore.dev>
In-Reply-To: <418916.patch.05b716fb4872@nixpkgs.nixlore.dev>
References: <418916@nixpkgs.nixlore.dev> <418916.patch.05b716fb4872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418916#discussion_r2160234056
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socat/package.nix b/pkgs/by-name/so/socat/package.nix
> @@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.dest-unreach.org/socat/";
>      platforms = platforms.unix;
>      license = with licenses; [ gpl2Only ];
> -    maintainers = [ ];
> +    maintainers = [ ryan4yin ];

```suggestion
    maintainers = with maintainers; [ ryan4yin ];
```
