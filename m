From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: build with `apple-sdk_15`, propagate `apple-sdk_12`
Date: Sat, 12 Oct 2024 03:22:07 +0000
Message-ID: <348027.c2408329692@nixpkgs.nixlore.dev>
In-Reply-To: <348027@nixpkgs.nixlore.dev>
References: <348027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348027#issuecomment-2408329692
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve moved the macOS version support stuff into `default.nix` to reduce duplication and keep it together in one place with one comment. I’m not quite sure how I feel about it; I think I might prefer exporting the SDK for building as a `passthru` in `qtbase` instead and using that in `qtModule`, but I’ll leave it up to @K900’s judgement.
