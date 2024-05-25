From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpac: 2.2.1 -> 2.4.0, clear knownVulnerabilities list
Date: Sat, 25 May 2024 20:38:43 +0000
Message-ID: <305402.rc1614864261@nixpkgs.nixlore.dev>
In-Reply-To: <305402.rc1610831847@nixpkgs.nixlore.dev>
References: <305402@nixpkgs.nixlore.dev> <305402.rc1610831847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305402#discussion_r1614864261
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpac/default.nix b/pkgs/applications/video/gpac/default.nix
> @@ -84,37 +61,13 @@ stdenv.mkDerivation rec {
>        "CVE-2023-37765"
>        "CVE-2023-37174"
>        "CVE-2023-23143"
> -      "CVE-2023-5998"

Thanks a lot for that!
