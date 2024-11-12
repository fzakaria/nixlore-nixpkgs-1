From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: New Darwin SDK pattern migration
Date: Tue, 12 Nov 2024 17:12:11 +0000
Message-ID: <354146.c2471118527@nixpkgs.nixlore.dev>
In-Reply-To: <354146@nixpkgs.nixlore.dev>
References: <354146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354146#issuecomment-2471118527
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably mention that you also want to get rid of `overrideSDK` and `darwin.apple_sdk_11_0.callPackage`.

Also, re:

> * The new pattern may cause [build issues](https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295#known-issues-5)

These issues will already be present. The new scheme is all that exists; the old stuff is just mostly‐inert shims. Doing the migration won’t break any package that wasn’t already broken (and will fix packages that were broken).
