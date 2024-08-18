From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Sun, 18 Aug 2024 16:05:37 +0000
Message-ID: <330897.rc1721009868@nixpkgs.nixlore.dev>
In-Reply-To: <330897.patch.4f5ccc4fe7d5@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.patch.4f5ccc4fe7d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1721009868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
> @@ -1,6 +1,6 @@
>  { lib
>  , stdenv
> -, boost
> +, boost ? ndn-cxx.boost

Isn't boost always defined? So this would never occur?
