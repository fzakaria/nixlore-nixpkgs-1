From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gitui:_0.25.2_=E2=86=92_0.26.1?=
Date: Mon, 15 Apr 2024 11:30:05 +0000
Message-ID: <304225.rc1565627855@nixpkgs.nixlore.dev>
In-Reply-To: <304225.patch.bd6629301036@nixpkgs.nixlore.dev>
References: <304225@nixpkgs.nixlore.dev> <304225.patch.bd6629301036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304225#discussion_r1565627855
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitui/package.nix b/pkgs/by-name/gi/gitui/package.nix
> @@ -6,44 +6,53 @@
> [...]
>  
>    # Getting app_config_path fails with a permission denied
>    checkFlags = [
>      "--skip=keys::key_config::tests::test_symbolic_links"
>    ];
>  
> -
>    meta = with lib; {

I'd like to suggest to remove `with lib;` here and change the meta definitions as needed to modernize this package even further.
