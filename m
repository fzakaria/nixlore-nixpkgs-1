From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 19:23:45 +0000
Message-ID: <303846.rc1566325775@nixpkgs.nixlore.dev>
In-Reply-To: <303846.rc1566239418@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev> <303846.rc1566239418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#discussion_r1566325775
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -37,6 +38,10 @@ python3.pkgs.buildPythonApplication rec {
>      hidapi=${ hidapi }/lib/

Oh no, I completely overlooked that, will fix now
Imagine having reading comprehension skills smh smh
