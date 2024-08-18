From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Sun, 18 Aug 2024 16:19:12 +0000
Message-ID: <330897.rc1721011869@nixpkgs.nixlore.dev>
In-Reply-To: <330897.rc1721009868@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.rc1721009868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1721011869
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
> @@ -1,6 +1,6 @@
>  { lib
>  , stdenv
> -, boost
> +, boost ? ndn-cxx.boost

Isn't this the way you suggested with passthru? I'm not familiar with that option, so I'm not really sure if it does use the same package automatically
