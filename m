From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix redirected and broken URLs
Date: Fri, 03 Nov 2023 08:16:53 +0000
Message-ID: <264442.rc1381273361@nixpkgs.nixlore.dev>
In-Reply-To: <264442.rc1380237202@nixpkgs.nixlore.dev>
References: <264442@nixpkgs.nixlore.dev> <264442.rc1380237202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264442#discussion_r1381273361
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/textadept/deps.nix b/pkgs/applications/editors/textadept/deps.nix
> @@ -36,7 +36,7 @@
>    };
>    # cdk
>    "t20200923.tar.gz" = {
> -    url = "http://github.com/ThomasDickey/cdk-snapshots/archive/refs/tags/t20200923.tar.gz";

Thanks for the review. I reverted this change.
