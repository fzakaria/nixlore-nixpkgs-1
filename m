From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt{5,6}: update for the new Darwin SDK
Date: Tue, 08 Oct 2024 05:14:50 +0000
Message-ID: <347216.c2398856609@nixpkgs.nixlore.dev>
In-Reply-To: <347216@nixpkgs.nixlore.dev>
References: <347216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347216#issuecomment-2398856609
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future cleaner‐uppers, to avoid making Randy build Qt again: `5.15/qtwebengine-darwin-checks.patch` can probably go now, and `5.15/qtwebengine-darwin-no-platform-check.patch` can probably be replaced by just rewriting the hardcoded `/usr/bin/xcodebuild` path to point to our `xcbuild`.
