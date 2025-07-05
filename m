From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad{,-vpn}: 2025.{6,3} -> 2025.7, openvpn-mullvad: 2.6.0 -> 2.6.8
Date: Sat, 05 Jul 2025 07:19:30 +0000
Message-ID: <422561.rc2186902672@nixpkgs.nixlore.dev>
In-Reply-To: <422561.patch.56b96d047913@nixpkgs.nixlore.dev>
References: <422561@nixpkgs.nixlore.dev> <422561.patch.56b96d047913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422561#discussion_r2186902672
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/openvpn.nix b/pkgs/applications/networking/mullvad/openvpn.nix
> @@ -69,38 +69,38 @@ openvpn.overrideAttrs (
>        # https://github.com/mullvad/openvpn/tags
>        (fetchMullvadPatch {
>          # "Reduce PUSH_REQUEST_INTERVAL to one second"
> -        commit = "4084b49de84e64c56584a378e85faf37973b6d6d";
> +        commit = "6fb5e33345831e2bb1df884343893b67ecb83be3";

Every other line where the commit changed, the hash immediately below it also changed. Except for this line. Possibly a bug with the update process?
