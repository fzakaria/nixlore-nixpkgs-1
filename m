From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Thu, 13 Aug 2026 23:18:08 +0000
Message-ID: <263295.rc3779814427@nixpkgs.nixlore.dev>
In-Reply-To: <263295.rc3777001194@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev> <263295.rc3777001194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#discussion_r3779814427
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -193,6 +193,9 @@
>  
>  - The `boot.readOnlyNixStore` has been removed. Control over bind mount options on `/nix/store` is now offered by the `boot.nixStoreMountOpts` option.
>  
> +- `environment.defaultPackages` was removed. To not leave systems without a
> +  editor, now `programs.nano.enable` is enabled by default.

https://github.com/NixOS/nixpkgs/commit/e6cd793a74c75f01c48731ed97d55da916fad19a

https://github.com/NixOS/nixpkgs/commit/5b9cdda1c2ae43315574bbe9950470be9911b0cd



https://github.com/NixOS/nixpkgs/blob/c63b1c68e4bf60df9369ab444f3bdd08e050af00/nixos/modules/programs/nano.nix#L16
