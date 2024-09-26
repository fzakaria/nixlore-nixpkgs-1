From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] go_1_21/buildGo121Module: remove
Date: Thu, 26 Sep 2024 13:26:13 +0000
Message-ID: <344622.rc1777078116@nixpkgs.nixlore.dev>
In-Reply-To: <344622.patch.ca579ba7b0c9@nixpkgs.nixlore.dev>
References: <344622@nixpkgs.nixlore.dev> <344622.patch.ca579ba7b0c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344622#discussion_r1777078116
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
> @@ -62,7 +61,7 @@ rec {
>    nomad_1_5 = throwUnsupportaed "nomad_1_5";
>  
>    nomad_1_6 = generic {
> -    buildGoModule = buildGo121Module;

Would you be able to remove nomad 1.6 entirely instead?
