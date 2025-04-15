From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openssh: 9.9p2 -> 10.0p2
Date: Tue, 15 Apr 2025 08:25:53 +0000
Message-ID: <397626.rc2043962384@nixpkgs.nixlore.dev>
In-Reply-To: <397626.rc2041586547@nixpkgs.nixlore.dev>
References: <397626@nixpkgs.nixlore.dev> <397626.rc2041586547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397626#discussion_r2043962384
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -11,30 +11,35 @@ in
>  {
>    openssh = common rec {
>      pname = "openssh";
> -    version = "9.9p2";
> +    version = "10.0p1";

Resolved with a `urlFor` function that hopefully can just become simpler in a future version.
