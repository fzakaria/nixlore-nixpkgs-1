From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: Add friedrichaltheide to maintainers
Date: Sun, 17 Mar 2024 11:26:20 +0000
Message-ID: <296595.rc1527478151@nixpkgs.nixlore.dev>
In-Reply-To: <296595.rc1527459938@nixpkgs.nixlore.dev>
References: <296595@nixpkgs.nixlore.dev> <296595.rc1527459938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296595#discussion_r1527478151
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -146,7 +146,7 @@ in stdenv.mkDerivation rec {
>      '';
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>      license = "GPL";
> -    maintainers = [ lib.maintainers.sander ];
> +    maintainers = [ lib.maintainers.sander friedrichaltheide ];

@leona-ya thanks, fixed
