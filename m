From: "nitrocode" <nitrocode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/team-list: add cloudposse team for atmos
Date: Tue, 13 Feb 2024 04:07:22 +0000
Message-ID: <288320.rc1487142654@nixpkgs.nixlore.dev>
In-Reply-To: <288320.rc1486735770@nixpkgs.nixlore.dev>
References: <288320@nixpkgs.nixlore.dev> <288320.rc1486735770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288320#discussion_r1487142654
X-GitHub-Login: nitrocode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atmos/default.nix b/pkgs/applications/networking/cluster/atmos/default.nix
> @@ -37,6 +37,6 @@ buildGoModule rec {
>      changelog = "https://github.com/cloudposse/atmos/releases/tag/v${version}";
>      description = "Universal Tool for DevOps and Cloud Automation (works with terraform, helm, helmfile, etc)";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ rb ];

Yes!
