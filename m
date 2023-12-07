From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: add libsoup_3 and glib-networking; fix runtime
Date: Thu, 07 Dec 2023 02:35:37 +0000
Message-ID: <271975.rc1418238318@nixpkgs.nixlore.dev>
In-Reply-To: <271975.patch.e286d7e6e365@nixpkgs.nixlore.dev>
References: <271975@nixpkgs.nixlore.dev> <271975.patch.e286d7e6e365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271975#discussion_r1418238318
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
> @@ -17,7 +17,9 @@
>  , libxdg_basedir
>  , wxGTK
>  # GStreamer
> +, glib-networking

Unused? 

```suggestion
```
