From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Tue, 14 May 2024 10:55:32 +0000
Message-ID: <310664.rc1599813277@nixpkgs.nixlore.dev>
In-Reply-To: <310664.rc1599750325@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.rc1599750325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1599813277
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -154,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
>      popd

The current process does not support both installations and will conflict. `dosbox` binary `dosbox` wrapper have the same name. It's hard to determine which one will launch first. We can, however, not rename the dosbox-staging at all, and create a wrapper instead at .dosbox-staging-wrapped. @AndersonTorres thoughts?, I am not particularly experienced with the wrapping process.
