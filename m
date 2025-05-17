From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Sat, 17 May 2025 19:09:18 +0000
Message-ID: <398998.c2888542623@nixpkgs.nixlore.dev>
In-Reply-To: <398998@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#issuecomment-2888542623
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Sidequest: question about signing macOS apps to allow use of special apple entitlements

For the macOS app we use the universal link feature to register as handler for `https://i.delta.chat`-links, this requires signing with "our" company (merlinux is the company that provides the apple dev account for the delta chat project) apple developer account to provide the special entitlement needed for that.
Are there any solutions for signing with special entitlements in the nix ecosystem at this point?

I could think of a solution when the nix foundation would have an apple developer account and you change the app id for the nix package it would theoretically be possible that the nix foundation signs it, but this would not work for self builders...
Or maybe nix could install it's own self signing certificate chain to the local certificate root on macOS, but that would be bypassing macOS security and possible making the end user system more vulnerable for attacks? 

Anyway you can live without the feature, so it is not a requirement, merely an interesting question.
