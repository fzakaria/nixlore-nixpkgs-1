From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: 0.29.2 -> 0.30.0
Date: Sat, 28 Oct 2023 13:45:02 +0000
Message-ID: <262189.rc1375256760@nixpkgs.nixlore.dev>
In-Reply-To: <262189.patch.449c520747fa@nixpkgs.nixlore.dev>
References: <262189@nixpkgs.nixlore.dev> <262189.patch.449c520747fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262189#discussion_r1375256760
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/zarf/default.nix b/pkgs/applications/networking/cluster/zarf/default.nix
> @@ -1,20 +1,20 @@
>  { lib
> -, buildGoModule
> +, buildGo121Module
>  , fetchFromGitHub
>  }:
>  
> -buildGoModule rec {
> +buildGo121Module rec {

why did this change? I do not see the need
