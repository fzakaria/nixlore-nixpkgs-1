From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Thu, 13 Aug 2026 16:04:19 +0000
Message-ID: <263295.rc3776995904@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#discussion_r3776995904
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -193,6 +193,9 @@
>  
>  - The `boot.readOnlyNixStore` has been removed. Control over bind mount options on `/nix/store` is now offered by the `boot.nixStoreMountOpts` option.
>  
> +- `environment.defaultPackages` was removed. To not leave systems without a

Maybe say that this removes perl, rsync and strace from the default package set?
