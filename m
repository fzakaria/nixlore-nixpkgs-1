From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Tue, 08 Sep 2026 12:39:58 +0000
Message-ID: <403243.c5585274273@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#issuecomment-5585274273
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @larry0x I think the best approach would be to wait for #557896 and then provide a source based and a binary based distributions of telegram swift (darwin only). Wdyt?

@WeetHet Even with Swift bumped to v6, it would not be possible to build this from source. Two blockers remain:
- No `xcodebuild` in nixpkgs
- Upstream (https://github.com/overtake/telegramswift) has not published source code update for >1 year

Fetching the binary from osx.telegram.org remains the only viable option.
