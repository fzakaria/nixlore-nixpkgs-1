From: "ragingpastry" <ragingpastry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: 0.29.2 -> 0.30.0
Date: Sun, 29 Oct 2023 01:59:45 +0000
Message-ID: <262189.rc1375355028@nixpkgs.nixlore.dev>
In-Reply-To: <262189.rc1375256760@nixpkgs.nixlore.dev>
References: <262189@nixpkgs.nixlore.dev> <262189.rc1375256760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262189#discussion_r1375355028
X-GitHub-Login: ragingpastry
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

Great question... I'll change it back. It was not working until I specified Go121 specifically, but now it appears to be working... hmm
