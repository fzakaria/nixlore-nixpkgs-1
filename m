From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Fix check on darwin with CGO_ENABLED=0
Date: Mon, 23 Dec 2024 16:02:59 +0000
Message-ID: <363041.rc1895907157@nixpkgs.nixlore.dev>
In-Reply-To: <363041.patch.9ab680edd729@nixpkgs.nixlore.dev>
References: <363041@nixpkgs.nixlore.dev> <363041.patch.9ab680edd729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363041#discussion_r1895907157
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
> @@ -19,14 +19,12 @@ buildGoModule rec {
>      "-X github.com/derailed/k9s/cmd.date=1970-01-01T00:00:00Z"
>    ];
>  
> -  tags = [ "netcgo" ];

Sorry for keeping the draft state for long days. I understand that removing both netgo and netcgo might work on current golang.

However, I am unable to reproduce this problem on my devices. It requires k8s clusters via VPN and using it on macOS. Therefore, I will close this PR. 🙇‍♂️
