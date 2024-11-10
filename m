From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovide: add missing cctools.libtool dependency
Date: Sun, 10 Nov 2024 06:34:11 +0000
Message-ID: <354914.r2425658326@nixpkgs.nixlore.dev>
In-Reply-To: <354914@nixpkgs.nixlore.dev>
References: <354914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354914#pullrequestreview-2425658326
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

Do you know if the `xcbuild` dependency is required? We no longer need it for `xcrun`, only `xcodebuild`.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
