From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update flutter327: 3.27.1 -> 3.27.4
Date: Tue, 11 Feb 2025 08:53:41 +0000
Message-ID: <380086.c2650171259@nixpkgs.nixlore.dev>
In-Reply-To: <380086@nixpkgs.nixlore.dev>
References: <380086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380086#issuecomment-2650171259
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## kazumi
> ```
> ERROR: noBrokenSymlinks: the symlink /nix/store/bsiqi92n2kd9kh92514r3hvgbxlihcg5-kazumi-1.5.1/app/kazumi/lib/libmpv.so.2 points to a missing target /nix/store/bsiqi92n2kd9kh92514r3hvgbxlihcg5-kazumi-1.5.1/app/kazumi/lib/libmpv.so.2.3.0
> ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
> ```
> 
> ## oneanime
> ```
> ERROR: noBrokenSymlinks: the symlink /nix/store/wd725xr7l1higimg0vw1sxawcbqwky5g-oneanime-1.3.7/app/oneanime/lib/libmpv.so.2 points to a missing target /nix/store/wd725xr7l1higimg0vw1sxawcbqwky5g-oneanime-1.3.7/app/oneanime/lib/libmpv.so.2.3.0
> ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
> ```

I have looked into these but as far as I can tell they are libmpv issues that are not related to my flutter update. Is there any way for me to check to make sure?
