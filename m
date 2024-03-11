From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mythtv: 32.0 -> 34.0
Date: Mon, 11 Mar 2024 08:12:00 +0000
Message-ID: <294844.c1987837748@nixpkgs.nixlore.dev>
In-Reply-To: <294844@nixpkgs.nixlore.dev>
References: <294844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294844#issuecomment-1987837748
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't use this package myself. If someone can confirm it works, the diff looks fine enough for me to merge aside from the spurious change to the `dont-source-os-release.patch` file that should probably be removed from this PR

The change in the patch file is just to correct the line numbers in the patch/source which have changed between releases. I know it's not absolutely necessary but 1. it saves a few (nano/mili)-seconds, 2. stops any output about offsets being printed, 3. allows future maintainers to more easily find the lines being patched in the source code. I'm happy to remove if not warranted.
