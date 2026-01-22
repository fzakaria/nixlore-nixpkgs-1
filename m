From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcbuild.xcrun: issues in fallback handling
Date: Thu, 22 Jan 2026 02:05:24 +0000
Message-ID: <376958.c3782098862@nixpkgs.nixlore.dev>
In-Reply-To: <376958@nixpkgs.nixlore.dev>
References: <376958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376958#issuecomment-3782098862
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I assumed (incorrectly) that the fix had made it to unstable. I was wrong. It has only made it to 25.11. The fix for unstable is currently on [staging-next](https://github.com/NixOS/nixpkgs/blob/aa220955e81ea69b267c18e74485abca2042c57e/pkgs/by-name/ap/apple-sdk/common/plists.nix), which will probably be merged to master soon-ish. I believe they’re currently waiting on Darwin to catch up and finish building.
