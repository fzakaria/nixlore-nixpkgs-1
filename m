From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.9.0 -> 2.1.0
Date: Tue, 22 Apr 2025 20:09:05 +0000
Message-ID: <398976.r2785214557@nixpkgs.nixlore.dev>
In-Reply-To: <398976@nixpkgs.nixlore.dev>
References: <398976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398976#pullrequestreview-2785214557
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think the macOS 11 regression of `mas account` is less bad than the regression the current version has on the latest OS release, so merging this. Hopefully we can pick up the 2.2.0 bump soon. Source build still needs work (and probably Swift 6 to be ready), so not for 25.05 I think.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
