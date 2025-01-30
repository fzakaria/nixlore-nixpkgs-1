From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Thu, 30 Jan 2025 14:28:14 +0000
Message-ID: <377863.rc1935705972@nixpkgs.nixlore.dev>
In-Reply-To: <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev> <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#discussion_r1935705972
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -399,7 +406,6 @@ let
>          for ext in ${toString allNativeMessagingHosts}; do
>              ln -sLt $out/lib/mozilla/native-messaging-hosts $ext/lib/mozilla/native-messaging-hosts/*
>          done
> -      '' + ''

spurious, remove
