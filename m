From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: 0.2.7 -> 0.2.7-unstable-2024-02-05
Date: Tue, 06 Feb 2024 03:39:34 +0000
Message-ID: <286592.rc1479185400@nixpkgs.nixlore.dev>
In-Reply-To: <286592.rc1479143206@nixpkgs.nixlore.dev>
References: <286592@nixpkgs.nixlore.dev> <286592.rc1479143206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286592#discussion_r1479185400
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/default.nix b/pkgs/tools/networking/ssl-proxy/default.nix
> @@ -4,18 +4,13 @@ buildGoModule rec {
>    pname = "ssl-proxy";
>    version = "0.2.7";

That makes a lot of sense, TIL. Fixed!
