From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.35.4 -> 0.35.25
Date: Sun, 19 Nov 2023 12:30:14 +0000
Message-ID: <268353.rc1398391334@nixpkgs.nixlore.dev>
In-Reply-To: <268353.patch.6cf03bd317f0@nixpkgs.nixlore.dev>
References: <268353@nixpkgs.nixlore.dev> <268353.patch.6cf03bd317f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268353#discussion_r1398391334
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/anytype/default.nix b/pkgs/applications/misc/anytype/default.nix
> @@ -2,13 +2,13 @@
>  
>  let
>    pname = "anytype";
> -  version = "0.35.4";
> +  version = "0.35.25-beta";

I can merge. Just want to know why you are updating this to an unreleased version instead to an release. Are there important fixes not present in any release?
