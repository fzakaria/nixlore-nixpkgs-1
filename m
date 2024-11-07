From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Thu, 07 Nov 2024 03:18:06 +0000
Message-ID: <353439.rc1831996624@nixpkgs.nixlore.dev>
In-Reply-To: <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1831996624
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -2,242 +2,317 @@
> [...]
> +      --replace-fail '/usr/bin/xcodebuild' 'xcodebuild' \
> +      --replace-fail '/usr/bin/xcrun' 'xcrun' \
> +      --replace-fail '/usr/bin/PListBuddy' 'PListBuddy'
> +  '';
> +}
> +```
> +
> +#### Package requires a non-default SDK or fails to build due to missing frameworks or symbols {#sec-darwin-troubleshooting-using-sdks}

I’d be partial to moving this first, since I think it’s more common than `xcrun` issues or packages that use Xcode build systems, especially since it often affects non‐Darwin‐specific software, but will leave this up to your judgement.
