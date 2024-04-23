From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.10.1 -> 0.10.2
Date: Tue, 23 Apr 2024 20:06:30 +0000
Message-ID: <306330.rc1576835353@nixpkgs.nixlore.dev>
In-Reply-To: <306330.rc1576635342@nixpkgs.nixlore.dev>
References: <306330@nixpkgs.nixlore.dev> <306330.rc1576635342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306330#discussion_r1576835353
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -71,19 +71,19 @@ let
>    libcava.src = fetchFromGitHub {
>      owner = "LukashonakV";
>      repo = "cava";
> -    rev = "0.10.1";
> +    rev = "0.10.2";

Upstream is still using 0.10.1 https://github.com/Alexays/Waybar/blob/0.10.2/subprojects/cava.wrap and 0.10.2 doesnt exist on cava. https://github.com/LukashonakV/cava/tags. Build might not be failing because the hash didn't change for that referenced derivation and is just using the cached artifact.
