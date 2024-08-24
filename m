From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Sat, 24 Aug 2024 07:46:37 +0000
Message-ID: <335755.rc1729793029@nixpkgs.nixlore.dev>
In-Reply-To: <335755.rc1729137660@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev> <335755.rc1729137660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#discussion_r1729793029
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
> @@ -2,33 +2,50 @@
> [...]
> +  cfg = config.services.timesyncd;
> +in
>  {
>  
>    options = {
>  
> -    services.timesyncd = {
> +    services.timesyncd = with types; {

I personally agree it's more readable like this and should be left as-is.

@SuperSandro2000 this is an instance of https://github.com/NixOS/nixpkgs/pull/336200.

Please refrain from nitpicking solely on formatting matters, it's a energy drain you have repeatedly been made aware of. Please stop.
