From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-butler: init at 0.11.7
Date: Wed, 22 May 2024 09:22:34 +0000
Message-ID: <311361.rc1609610755@nixpkgs.nixlore.dev>
In-Reply-To: <311361.patch.f19fc0788623@nixpkgs.nixlore.dev>
References: <311361@nixpkgs.nixlore.dev> <311361.patch.f19fc0788623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311361#discussion_r1609610755
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-butler/package.nix b/pkgs/by-name/gi/git-butler/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pname = "git-butler";
> +  version = "0.11.7";
> +  build_version = "889";
> +
> +  src = {
> +    x86_64-darwin = fetchurl {
> +      url =
> +        "https://releases.gitbutler.com/releases/release/${version}-${build_version}/macos/x86_64/GitButler_${version}_x64.dmg";

Let's make this `urls` and put a internet archive URL too, same for the other downloads
