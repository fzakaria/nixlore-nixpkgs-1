From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: 0.1.5 -> 0.1.6
Date: Fri, 19 Jul 2024 18:27:29 +0000
Message-ID: <328474.rc1684804193@nixpkgs.nixlore.dev>
In-Reply-To: <328474.patch.aa932ca39e65@nixpkgs.nixlore.dev>
References: <328474@nixpkgs.nixlore.dev> <328474.patch.aa932ca39e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328474#discussion_r1684804193
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
> @@ -4,8 +4,7 @@
>    buildBazelPackage,
>    fetchFromGitHub,
>    bazel_6,
> -  jdk,
> -  git,
> +  jdk

I'd always keep the comma at the end, it makes it easier to extend in the future and to re-organize imports.
