From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.packagesFromDirectoryRecursive: refactor
Date: Tue, 03 Dec 2024 11:10:07 +0000
Message-ID: <359941.rc1867521883@nixpkgs.nixlore.dev>
In-Reply-To: <359941.rc1866507965@nixpkgs.nixlore.dev>
References: <359941@nixpkgs.nixlore.dev> <359941.rc1866507965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359941#discussion_r1867521883
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -360,52 +363,30 @@ in
>        directory,
>        ...
>      }:
> +    assert pathIsDirectory directory;

Thanks for debugging it!  :heart:
