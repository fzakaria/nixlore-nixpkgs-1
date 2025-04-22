From: "Morxemplum" <Morxemplum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mcpelauncher-ui-qt
Date: Tue, 22 Apr 2025 23:56:17 +0000
Message-ID: <400889.c2822738185@nixpkgs.nixlore.dev>
In-Reply-To: <400889@nixpkgs.nixlore.dev>
References: <400889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400889#issuecomment-2822738185
X-GitHub-Login: Morxemplum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the pull request that you have linked seems to close an issue that produces pretty much the same log output that you have included in this issue. As the original issue describes, this is a failure with Qt 6.9.0, which has been merged into nixpkgs a few weeks back.

As this pull request is fairly recent, there currently is no point release that incorporates the needed patch. We'll need to fetchpatch as a workaround until the next release comes out.
