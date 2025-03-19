From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron-bin is chronically outdated
Date: Wed, 19 Mar 2025 23:26:04 +0000
Message-ID: <295770.c2738505187@nixpkgs.nixlore.dev>
In-Reply-To: <295770@nixpkgs.nixlore.dev>
References: <295770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295770#issuecomment-2738505187
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also of note: it's good and all that we're removing our outdated electron versions, but not every electron app is using our own electron. Those packages might be using some ancient version of electron, but we don't know about it.

In cases like `lx-music-store`, where we replace the bundled electron we might still be stuck to upstream electron version of choice, but at least we know.
