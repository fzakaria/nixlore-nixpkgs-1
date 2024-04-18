From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 18 Apr 2024 09:24:24 +0000
Message-ID: <279789.rc1570351499@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1570351499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh b/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh
> @@ -0,0 +1,96 @@
> [...]
> +    awk '{ gsub(/^.+]\(</, ""); gsub(/>).+/, ""); print }'
> +}
> +
> +check_repo() {
> +    test -d "$1" && test -f "$1/AnalogDisplay.md" && test -f "$1/DigitalDisplay.md"
> +}
> +
> +main() {

We could just drop the main function
