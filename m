From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: Disable lcevcdecoder plugin
Date: Tue, 06 May 2025 22:50:57 +0000
Message-ID: <404716.rc2076469523@nixpkgs.nixlore.dev>
In-Reply-To: <404716.patch.70e2c348ce5e@nixpkgs.nixlore.dev>
References: <404716@nixpkgs.nixlore.dev> <404716.patch.70e2c348ce5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404716#discussion_r2076469523
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -20,8 +20,6 @@
>    opencvSupport ? false,
>    opencv4,
>    faad2,
> -  lcevcdecSupport ? lib.meta.availableOn stdenv.hostPlatform lcevcdec,

Setting lcevcdecSupport to false by default should be enough
