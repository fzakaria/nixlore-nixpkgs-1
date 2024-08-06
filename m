From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Use native DNS resolver
Date: Tue, 06 Aug 2024 12:57:13 +0000
Message-ID: <329114.rc1705490813@nixpkgs.nixlore.dev>
In-Reply-To: <329114.rc1705157449@nixpkgs.nixlore.dev>
References: <329114@nixpkgs.nixlore.dev> <329114.rc1705157449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329114#discussion_r1705490813
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
> @@ -19,7 +19,7 @@ buildGoModule rec {
>      "-X github.com/derailed/k9s/cmd.date=1970-01-01T00:00:00Z"
>    ];
>  
> -  tags = [ "netgo" ];
> +  tags = [ "netcgo" ];

Do you have an example of an issue? I surveyed the k9s issue tracker and couldn't find anything pointing to a cgo issue.
