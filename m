From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: disable vulkan by default
Date: Wed, 01 Nov 2023 18:10:58 +0000
Message-ID: <264839.rc1379144100@nixpkgs.nixlore.dev>
In-Reply-To: <264839.rc1379071474@nixpkgs.nixlore.dev>
References: <264839@nixpkgs.nixlore.dev> <264839.rc1379071474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264839#discussion_r1379144100
X-GitHub-Login: nrdxp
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

I thought about it, but since I cannot reproduce the issue on my system, wasn't sure what exactly to put there. Seems its only particular AMD chips that are affected, by that's just a guess.
