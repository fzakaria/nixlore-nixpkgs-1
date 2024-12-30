From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Mon, 30 Dec 2024 20:27:03 +0000
Message-ID: <368631.rc1899775794@nixpkgs.nixlore.dev>
In-Reply-To: <368631.rc1899769341@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev> <368631.rc1899769341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#discussion_r1899775794
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -121,5 +126,26 @@ let
>            --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
>      '';
>    };
> +
> +  meta = with lib; {

> okay?

it should be the same as before this PR (except the platforms change)


> This PR does not cleanly list package outputs after merging. do you know why this err?

Your first commit title is not following the commit convention, and ofborg can't parse that.

Also, please squash your `spotube:` related commits into one commit.
*One way to do it is using: `git rebase -i HEAD~4`*
