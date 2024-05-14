From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Tue, 14 May 2024 10:04:46 +0000
Message-ID: <310664.rc1599750967@nixpkgs.nixlore.dev>
In-Reply-To: <310664.rc1599750325@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.rc1599750325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1599750967
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -154,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
>      popd

Otherwise base DOSBox will run if the user has it in their path.
