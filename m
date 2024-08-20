From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Tue, 20 Aug 2024 08:30:13 +0000
Message-ID: <330897.rc1722910338@nixpkgs.nixlore.dev>
In-Reply-To: <330897.rc1721009868@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.rc1721009868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1722910338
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

We need to guarantee that the same version of boost is used for both the NDN library (ndn-cxx) and the applications (ndn-tools, nfd, ...). Is this the most appropriate way?
