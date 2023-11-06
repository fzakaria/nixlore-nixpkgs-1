From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 9.0.1 -> 10.1.1
Date: Mon, 06 Nov 2023 12:12:34 +0000
Message-ID: <264207.rc1383237862@nixpkgs.nixlore.dev>
In-Reply-To: <264207.patch.2540af169e2e@nixpkgs.nixlore.dev>
References: <264207@nixpkgs.nixlore.dev> <264207.patch.2540af169e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264207#discussion_r1383237862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6856,6 +6856,8 @@ self: super: with self; {
>  
>    mitmproxy = callPackage ../development/python-modules/mitmproxy { };
>  
> +  mitmproxy-rs = callPackage ../development/python-modules/mitmproxy-rs { };
> +
>    mitmproxy-wireguard = callPackage ../development/python-modules/mitmproxy-wireguard { };

Dropping that in another PR. To quote the PR:

https://togithub.com/mitmproxy/mitmproxy/pull/5909

> mitmproxy-wireguard is already shipping in 9.0, but we will add more non-WireGuard stuff written in Rust.
