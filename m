From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eternal-terminal: 6.2.4 -> 6.2.8
Date: Sat, 04 May 2024 06:35:02 +0000
Message-ID: <308918.rc1589910649@nixpkgs.nixlore.dev>
In-Reply-To: <308918.patch.227a81c1b231@nixpkgs.nixlore.dev>
References: <308918@nixpkgs.nixlore.dev> <308918.patch.227a81c1b231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308918#discussion_r1589910649
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/eternal-terminal/default.nix b/pkgs/tools/networking/eternal-terminal/default.nix
> @@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://eternalterminal.dev/";
>      changelog = "https://github.com/MisterTea/EternalTerminal/releases/tag/et-v${version}";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ dezgeg ];
> +    maintainers = with maintainers; [ dezgeg jshort ];

It seems that you haven't add yourself to the maintainer list. Please refer to <https://github.com/NixOS/nixpkgs/tree/master/maintainers> and make a separate commit that updates the list before making changes.
