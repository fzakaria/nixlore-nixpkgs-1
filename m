From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Sat, 20 Sep 2025 14:26:41 +0000
Message-ID: <397284.rc2365647567@nixpkgs.nixlore.dev>
In-Reply-To: <397284.rc2362497025@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev> <397284.rc2362497025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2365647567
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktoppr/0001-updated-version-in-code-as-well.patch b/pkgs/by-name/de/desktoppr/0001-updated-version-in-code-as-well.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/desktoppr/main.swift
> ++++ b/desktoppr/main.swift
> +@@ -22,7 +22,7 @@ import Foundation
> + import AppKit
> + import CryptoKit
> +
> +-let version = "0.5b"
> ++let version = "0.5"

I didn't know about this argument, thanks! I changed it to do this instead of `substituteInPlace`.
