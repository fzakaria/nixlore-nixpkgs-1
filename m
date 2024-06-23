From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud: darwin support
Date: Sun, 23 Jun 2024 00:03:39 +0000
Message-ID: <321727.c2184256640@nixpkgs.nixlore.dev>
In-Reply-To: <321727@nixpkgs.nixlore.dev>
References: <321727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321727#issuecomment-2184256640
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo I've disabled those tests, as they seem to be network related.

@cpu I didn't notice earlier the second variant - `blightmud-tts`. Now it compiles fine too (added  2 extra Darwin frameworks, AVFoundation and AppKit)
