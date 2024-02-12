From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/team-list: add cloudposse team for atmos
Date: Mon, 12 Feb 2024 20:27:46 +0000
Message-ID: <288320.rc1486735770@nixpkgs.nixlore.dev>
In-Reply-To: <288320.patch.b7b5ba669fea@nixpkgs.nixlore.dev>
References: <288320@nixpkgs.nixlore.dev> <288320.patch.b7b5ba669fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288320#discussion_r1486735770
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atmos/default.nix b/pkgs/applications/networking/cluster/atmos/default.nix
> @@ -37,6 +37,6 @@ buildGoModule rec {
>      changelog = "https://github.com/cloudposse/atmos/releases/tag/v${version}";
>      description = "Universal Tool for DevOps and Cloud Automation (works with terraform, helm, helmfile, etc)";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ rb ];

Why is @nitrocode being removed?
EDIT: Oops, that's yourself.
