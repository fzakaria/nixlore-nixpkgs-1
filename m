From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-panel: unstable-2023-09-22 -> unstable-2023-11-13
Date: Fri, 10 Nov 2023 13:17:08 +0000
Message-ID: <266378.rc1389380888@nixpkgs.nixlore.dev>
In-Reply-To: <266378.rc1388408081@nixpkgs.nixlore.dev>
References: <266378@nixpkgs.nixlore.dev> <266378.rc1388408081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266378#discussion_r1389380888
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-panel/package.nix b/pkgs/by-name/co/cosmic-panel/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  justFlags = [
> +    "--set"
> +    "prefix"
> +    (placeholder "out")
> +    "--set"
> +    "bin-src"
> +    "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-panel"

> @alyssais I mean I like it, and I'll probably maintain this fully, and it is more readable to me IMO, I'll most likely be the main maintainer since I'm kind of unofficially heading the COSMIC for NixOS effort?

??? I'm currently the only listed maintainer for this package, and I wrote ~the majority~ (edit: actually it looks like I missed a couple of package additions) of the cosmic-epoch packages that are currently in Nixpkgs.  We can be co-maintainers, but that isn't really going to work if one of us starts unilaterally redoing the other's code to suit their own preferences.
