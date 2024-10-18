From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microsoft-edge: Mirror google-chrome derivation
Date: Fri, 18 Oct 2024 19:16:11 +0000
Message-ID: <347836.r2378768508@nixpkgs.nixlore.dev>
In-Reply-To: <347836@nixpkgs.nixlore.dev>
References: <347836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347836#pullrequestreview-2378768508
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your PR! I agree with the removal of the non-stable channels. Many of the refactors look cleaner, but I'm not experienced with this derivation to judge all those dependency and build script changes. Review from another maintainer would be very welcome. I'll only leave some nits.

Next time when you make big refactors, please do it in multiple commits, For example a by-name migration and a many lines of formatting changes should be in separate commits. It's harder to review when the diff only says removed every line of microsoft-edge/browser.nix, added every line of microsoft-edge/package.nix.
