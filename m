From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsmtp: drop as upstream has gone
Date: Tue, 19 Dec 2023 00:11:04 +0000
Message-ID: <275301.rc1430771254@nixpkgs.nixlore.dev>
In-Reply-To: <275301.patch.517916e94f7d@nixpkgs.nixlore.dev>
References: <275301@nixpkgs.nixlore.dev> <275301.patch.517916e94f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275301#discussion_r1430771254
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -994,6 +994,7 @@ mapAliases ({
>    virtmanager-qt = throw "'virtmanager-qt' has been renamed to/replaced by 'virt-manager-qt'"; # Converted to throw 2023-09-10
>    vivaldi-widevine = throw "'vivaldi-widevine' has been renamed to/replaced by 'widevine-cdm'"; # Added 2023-02-25
>    vkBasalt = vkbasalt; # Added 2022-11-22
> +  vsmtp = throw "'vsmtp' as been removed, upstream gone"; # Added 2023-12-18

s/as/has ?
