From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init at 7.6.25.4122001
Date: Fri, 03 Jan 2025 04:19:44 +0000
Message-ID: <365333.rc1901455380@nixpkgs.nixlore.dev>
In-Reply-To: <365333.patch.90e9be373986@nixpkgs.nixlore.dev>
References: <365333@nixpkgs.nixlore.dev> <365333.patch.90e9be373986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365333#discussion_r1901455380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +    ]
> +    ++ (lib.optionals stdenv.hostPlatform.isAarch64 [
> +      gst_all_1.gstreamer
> +      gst_all_1.gst-plugins-base
> +      gst_all_1.gst-plugins-good
> +      gst_all_1.gst-plugins-bad
> +      gst_all_1.gst-libav
> +    ]);

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-base
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-libav
    ];
```
