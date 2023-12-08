From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: v0.0.28 -> v0.0.29
Date: Fri, 08 Dec 2023 14:41:21 +0000
Message-ID: <272322.rc1420573000@nixpkgs.nixlore.dev>
In-Reply-To: <272322.rc1419491579@nixpkgs.nixlore.dev>
References: <272322@nixpkgs.nixlore.dev> <272322.rc1419491579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272322#discussion_r1420573000
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -31,6 +31,7 @@ let
>    rlinkLibs = if stdenv.isDarwin then [
>      darwin.libobjc
>      darwin.apple_sdk_11_0.frameworks.AppKit
> +    darwin.apple_sdk_11_0.frameworks.VisionKit

Done, it is working in my local machine now.
