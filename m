From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mupdf-headless: init at 1.23.6
Date: Thu, 11 Jan 2024 20:16:33 +0000
Message-ID: <280285.r1816553603@nixpkgs.nixlore.dev>
In-Reply-To: <280285@nixpkgs.nixlore.dev>
References: <280285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280285#pullrequestreview-1816553603
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why remove `desktopToDarwinBundle`? Does the package come with an app bundle for macOS nowadays? The build input might not seem used but it brings in a setup-hook.

Making `desktopToDarwinBundle` depend on whether or not it's being built "headless" should be sufficient, no?
