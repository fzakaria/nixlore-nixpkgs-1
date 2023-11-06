From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: disable vulkan by default
Date: Mon, 06 Nov 2023 02:25:43 +0000
Message-ID: <264839.rc1382726090@nixpkgs.nixlore.dev>
In-Reply-To: <264839.rc1379071474@nixpkgs.nixlore.dev>
References: <264839@nixpkgs.nixlore.dev> <264839.rc1379071474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264839#discussion_r1382726090
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -10,7 +10,7 @@
>  , qtwebengine
>  , enableWideVine ? false
>  , widevine-cdm
> -, enableVulkan ? stdenv.isLinux
> +, enableVulkan ? false

I'm also experiencing problems on i915 on Alder Lake (Framework 12th Gen Intel)

Maybe a comment could just say "Crashes or has responsiveness issues on multiple graphics vendors (2023-11-05)"?

There may be an upstream Qt bug about it that could be referenced as well
