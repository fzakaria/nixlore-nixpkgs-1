From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: 0.9.34 -> 0.9.36
Date: Sat, 19 Apr 2025 03:52:00 +0000
Message-ID: <399667.rc2051371588@nixpkgs.nixlore.dev>
In-Reply-To: <399667.patch.cadf02efa232@nixpkgs.nixlore.dev>
References: <399667@nixpkgs.nixlore.dev> <399667.patch.cadf02efa232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399667#discussion_r2051371588
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymediainfo/default.nix b/pkgs/development/python-modules/pymediainfo/default.nix
> @@ -48,6 +48,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/sbraz/pymediainfo";
>      changelog = "https://github.com/sbraz/pymediainfo/releases/tag/v${version}";
>      license = licenses.mit;
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ philipdb ];

```suggestion
    maintainers = with lib.maintainers; [ philipdb ];
```
