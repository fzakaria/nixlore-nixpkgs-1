From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ludusavi: 0.25.0 -> 0.27.0
Date: Fri, 27 Dec 2024 10:30:53 +0000
Message-ID: <358080.rc1898427995@nixpkgs.nixlore.dev>
In-Reply-To: <358080.patch.61f4f1721d47@nixpkgs.nixlore.dev>
References: <358080@nixpkgs.nixlore.dev> <358080.patch.61f4f1721d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358080#discussion_r1898427995
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
> @@ -94,7 +109,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/mtkennerly/ludusavi";
>      changelog = "https://github.com/mtkennerly/ludusavi/blob/v${version}/CHANGELOG.md";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ pasqui23 ];
> +    maintainers = with maintainers; [ pasqui23 megheaiulian];

```suggestion
    maintainers = with maintainers; [ pasqui23 megheaiulian ];
```
Should be in a separate commit `ludusavi: add megheaiulian as maintainer`

Optionally make another commit `ludusavi: format with nixfmt` to ensure CI checks formatting for this file in the future
