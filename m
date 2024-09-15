From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potentially deprecate or change source for Duckstation due to License Change
Date: Sun, 15 Sep 2024 14:34:50 +0000
Message-ID: <341915.c2351620136@nixpkgs.nixlore.dev>
In-Reply-To: <341915@nixpkgs.nixlore.dev>
References: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915#issuecomment-2351620136
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What an unfortunate situation.

The relicensing does not affect old versions, as FOSS licences are irrevocable by design. Even contributors that agreed to relicense their contributions under the new licence cannot revoke their previous grant to us, so we can package the current version indefinitely.

I think that continuing to include packaging expressions for future versions of DuckStation should not in itself be a licence violation, since they are not by themselves derivative works of DuckStation, so long as we have the license set appropriately to ensure that Hydra does not create any derivative works itself. On the other hand, we would essentially be providing code that can only be used by infringing copyright. There’s precedent for that, though, like the options in the FFmpeg package that allow you to combine incompatibly‐licensed dependencies.
