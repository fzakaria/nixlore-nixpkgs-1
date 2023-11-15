From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir / erlang OTP : enable `wxWebView`
Date: Wed, 15 Nov 2023 21:52:35 +0000
Message-ID: <267712.c1813319172@nixpkgs.nixlore.dev>
In-Reply-To: <267712@nixpkgs.nixlore.dev>
References: <267712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267712#issuecomment-1813319172
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It lools like wx needs to be compiled with the webview flag for it to be enabled
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/wxwidgets/wxGTK32.nix#L111
And its only enabled by default on darwin.
Also by default im not sure if erlang is using yhe right wxgtk , if its not you can pass it as wxpackages i think.
Would you mind trying to enable webview and also to pass the right package to erlang upon compilation.
