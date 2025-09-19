From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Fri, 19 Sep 2025 12:49:56 +0000
Message-ID: <397284.rc2362782753@nixpkgs.nixlore.dev>
In-Reply-To: <397284.rc2362497025@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev> <397284.rc2362497025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2362782753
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

It's a patch file because it's modified slightly from the one on GitHub. I removed the Xcode version bump since the Xcode project isn't used anyway and it was causing a merge conflict when I cherry picked it onto the v0.5 tag. So that's why I only kept the one in the command. Although I could get away with just one file for the version by making the main.swift read the version from the package.swift.
