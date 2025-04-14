From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openssh: 9.9p2 -> 10.0p2
Date: Mon, 14 Apr 2025 15:48:08 +0000
Message-ID: <397626.rc2042434122@nixpkgs.nixlore.dev>
In-Reply-To: <397626.rc2041586547@nixpkgs.nixlore.dev>
References: <397626@nixpkgs.nixlore.dev> <397626.rc2041586547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397626#discussion_r2042434122
X-GitHub-Login: dasJ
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

Yeah, that's what I meant ;) The download URL needs to use 10.0p1 instead of `${version}`
