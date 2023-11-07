From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Tue, 07 Nov 2023 12:55:07 +0000
Message-ID: <265556.rc1384868415@nixpkgs.nixlore.dev>
In-Reply-To: <265556.rc1384616616@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev> <265556.rc1384616616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#discussion_r1384868415
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
> @@ -25,10 +30,99 @@ perlPackages.buildPerlPackage rec {
> [...]
> +    URI
> +    URIFind
> +    UUIDTiny
> +    XMLParser
> +    XMLSimple
> +    YAMLLibYAML
> +  ]
> +  # ++ (lib.optional stdenv.isDarwin perlPackages.MacFSEvents)

You can leave it as it is. This is not important. I was just wondering if this was some kind of leftover. You gave me the answer. I'm fine with that.
