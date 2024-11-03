From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gn1924: drop
Date: Sun, 03 Nov 2024 14:54:40 +0000
Message-ID: <353310.rc1826999770@nixpkgs.nixlore.dev>
In-Reply-To: <353310.patch.bfca4e1e7367@nixpkgs.nixlore.dev>
References: <353310@nixpkgs.nixlore.dev> <353310.patch.bfca4e1e7367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353310#discussion_r1826999770
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -472,6 +472,7 @@ mapAliases {
>    gnuradio3_9 = throw "gnuradio3_9 has been removed because it is not compatible with the latest volk and it had no dependent packages which justified it's distribution"; # Added 2024-07-28
>    gnuradio3_9Minimal = throw "gnuradio3_9Minimal has been removed because it is not compatible with the latest volk and it had no dependent packages which justified it's distribution"; # Added 2024-07-28
>    gnuradio3_9Packages = throw "gnuradio3_9Minimal has been removed because it is not compatible with the latest volk and it had no dependent packages which justified it's distribution"; # Added 2024-07-28
> +  gn1924 = throw "gn1924 has been removed because it was be used by envoy and any other package."; # Added 2024-11-03

```suggestion
  gn1924 = throw "gn1924 has been removed because it was broken and no longer used by envoy."; # Added 2024-11-03
```
