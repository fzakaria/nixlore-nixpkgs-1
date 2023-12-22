From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptowatch-desktop: remove from nixpkgs
Date: Fri, 22 Dec 2023 02:46:13 +0000
Message-ID: <275945.rc1434665580@nixpkgs.nixlore.dev>
In-Reply-To: <275945.patch.f00208148de5@nixpkgs.nixlore.dev>
References: <275945@nixpkgs.nixlore.dev> <275945.patch.f00208148de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275945#discussion_r1434665580
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -151,6 +151,7 @@ mapAliases ({
>    composable_kernel = throw "'composable_kernel' has been replaced with 'rocmPackages.composable_kernel'"; # Added 2023-10-08
>    cpp-ipfs-api = cpp-ipfs-http-client; # Project has been renamed. Added 2022-05-15
>    crispyDoom = crispy-doom; # Added 2023-05-01
> +  cryptowatch-desktop = throw "Cryptowatch Desktop was sunset on September 30th 2023 and has been removed from nixpkgs";

I don't think there are guidelines about it but feels like we should add  `# Added 2023-12-22`
