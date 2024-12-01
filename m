From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sun, 01 Dec 2024 10:02:37 +0000
Message-ID: <359984.rc1864807602@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc1862729349@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc1862729349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1864807602
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -358,54 +367,38 @@ in
>      {
>        callPackage,
>        directory,
> +      recurseIntoDirectory ? lib.id,

PS: That discussion can as well be deferred to a later PR, if this proves to be a contention point.
