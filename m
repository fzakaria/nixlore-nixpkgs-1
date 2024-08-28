From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoofdpi: init at 0.10.12
Date: Wed, 28 Aug 2024 05:31:22 +0000
Message-ID: <337795.rc1734014673@nixpkgs.nixlore.dev>
In-Reply-To: <337795.patch.39190e44d41b@nixpkgs.nixlore.dev>
References: <337795@nixpkgs.nixlore.dev> <337795.patch.39190e44d41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337795#discussion_r1734014673
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorHash = "sha256-47Gt5SI6VXq4+1T0LxFvQoYNk+JqTt3DonDXLfmFBzw=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/xvzc/SpoofDPI";
> +    description = "A simple and fast anti-censorship tool written in Go";
> +    license = licenses.asl20;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ s0me1newithhand7s ];

```suggestion
  meta = {
    homepage = "https://github.com/xvzc/SpoofDPI";
    description = "A simple and fast anti-censorship tool written in Go";
    license = lib.licenses.asl20;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ s0me1newithhand7s ];
```
