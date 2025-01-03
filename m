From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ludusavi: 0.25.0 -> 0.27.0
Date: Fri, 03 Jan 2025 14:50:33 +0000
Message-ID: <358080.rc1901856733@nixpkgs.nixlore.dev>
In-Reply-To: <358080.rc1898427995@nixpkgs.nixlore.dev>
References: <358080@nixpkgs.nixlore.dev> <358080.rc1898427995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358080#discussion_r1901856733
X-GitHub-Login: megheaiulian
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

@donovanglover Thank you for the feedback. Please check again!
