From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {flexcpp, bisoncpp}: adopt and update
Date: Fri, 11 Oct 2024 16:50:55 +0000
Message-ID: <347109.rc1797210601@nixpkgs.nixlore.dev>
In-Reply-To: <347109.rc1791086480@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev> <347109.rc1791086480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109#discussion_r1797210601
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flexcpp/package.nix b/pkgs/by-name/fl/flexcpp/package.nix
> @@ -0,0 +1,99 @@
> +{
> +  lib,
> +  bisoncpp,

Line 61.
This is a more or less typical design pattern: we tests reverse dependencies so that we can guarrantee that e.g. updating flexcpp does not break existing bisoncpp.

You can see a similar thing at live555.
