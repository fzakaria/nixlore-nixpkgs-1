From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Thu, 07 Nov 2024 03:17:19 +0000
Message-ID: <353439.rc1831996145@nixpkgs.nixlore.dev>
In-Reply-To: <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1831996145
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -2,242 +2,317 @@
> [...]
> +  ];
> +  __structuredAttrs = true;
> +}
> +```
> +
> +##### Fixing absolute paths to `xcodebuild`, `xcrun`, and `PListBuddy` {#sec-darwin-troubleshooting-xcodebuild-absolute-paths}
> +
> +Many build systems hardcode the absolute paths to `xcodebuild`, `xcrun`, and `PListBuddy` as `/usr/bin/xcodebuild`, `/usr/bin/xcrun`, and `/usr/bin/PListBuddy` respectively.

It’s `PlistBuddy` (lowercase `l`) and `/usr/libexec/PlistBuddy` (not `/usr/bin`).
