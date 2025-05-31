From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Sat, 31 May 2025 02:56:11 +0000
Message-ID: <398998.rc2117100896@nixpkgs.nixlore.dev>
In-Reply-To: <398998.patch.1c4d9720dab7@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev> <398998.patch.1c4d9720dab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#discussion_r2117100896
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltachat-tauri/package.nix b/pkgs/by-name/de/deltachat-tauri/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      python3
> +      wrapGAppsHook4
> +    ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    libayatana-appindicator
> +    openssl
> +    webkitgtk_4_1

```suggestion
    webkitgtk_4_1
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-libav
    gst_all_1.gst-vaapi
```

those seem to be also needed
