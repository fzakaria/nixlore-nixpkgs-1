From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.kivy: 2.1.0 -> 2.3.0
Date: Sat, 30 Mar 2024 17:47:56 +0000
Message-ID: <300169.rc1545468790@nixpkgs.nixlore.dev>
In-Reply-To: <300169.patch.3bb637318bb7@nixpkgs.nixlore.dev>
References: <300169@nixpkgs.nixlore.dev> <300169.patch.3bb637318bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300169#discussion_r1545468790
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -6,29 +6,20 @@
>  , Accelerate, ApplicationServices, AVFoundation, libcxx
>  , withGstreamer ? true
>  , gst_all_1
> -, pillow, requests, pygments
> +, pillow, requests, pygments, packaging

Sorry I should have been clearer, I meant this one as well
