From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plots: drop
Date: Wed, 12 Feb 2025 03:07:46 +0000
Message-ID: <379516.rc1951912952@nixpkgs.nixlore.dev>
In-Reply-To: <379516.patch.9a4dedf2995a@nixpkgs.nixlore.dev>
References: <379516@nixpkgs.nixlore.dev> <379516.patch.9a4dedf2995a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379516#discussion_r1951912952
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1097,6 +1097,7 @@ mapAliases {
>    pipewire_0_2 = throw "pipewire_0_2 has been removed as it is outdated and no longer used"; # Added 2024-07-28
>    pipewire-media-session = throw "pipewire-media-session is no longer maintained and has been removed. Please use Wireplumber instead.";
>    pleroma-otp = throw "'pleroma-otp' has been renamed to/replaced by 'pleroma'"; # Converted to throw 2024-10-17
> +  plots = throw "'plots' has been replaced by 'gnome-graphs'";

```suggestion
  plots = throw "'plots' has been replaced by 'gnome-graphs'"; # Added 2025-02-05
```
