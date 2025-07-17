From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: add arch64-linux support
Date: Thu, 17 Jul 2025 17:02:03 +0000
Message-ID: <422060.c3084785191@nixpkgs.nixlore.dev>
In-Reply-To: <422060@nixpkgs.nixlore.dev>
References: <422060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422060#issuecomment-3084785191
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto-update doesn't work for this package because there are a number of hashes which need to be updated besides that for the two architectures:

1. The manifest; Hash of the `src` as determined by the developer.
2. Manifest signature; The GPG signature of the manifest.

I don't know how to write an updater to handle all of that.
