From: "jbbjarnason" <jbbjarnason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add zerotier desktop UI
Date: Tue, 07 Jan 2025 11:06:27 +0000
Message-ID: <371419.rc1905290041@nixpkgs.nixlore.dev>
In-Reply-To: <371419.rc1904180989@nixpkgs.nixlore.dev>
References: <371419@nixpkgs.nixlore.dev> <371419.rc1904180989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371419#discussion_r1905290041
X-GitHub-Login: jbbjarnason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix b/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      --replace "/usr/share/zerotier/ZeroTierIcon.png" "$out/share/zerotier/ZeroTierIcon.png"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/zerotier/DesktopUI";
> +    description = "ZeroTier Desktop UI";
> +    license = licenses.mpl20;
> +    platforms = platforms.linux;

libappindicator is not currently supported on darwin in nixpkgs, will add to badPlatforms
