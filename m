From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 20 Apr 2024 19:41:12 +0000
Message-ID: <303682.rc1573382456@nixpkgs.nixlore.dev>
In-Reply-To: <303682.patch.6156a117b118@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.patch.6156a117b118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1573382456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/implot/demos/default.nix b/pkgs/by-name/im/implot/demos/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    [
> +      imgui
> +      imnodes
> +      implot
> +      (lib.getDev fmt)
> +      iir1
> +      (lib.getDev openssl)
> +      (lib.getDev curl)

Isn't this chosen automatically?
