From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbmuxd2: add a missing import of `<algorithm>`
Date: Sun, 29 Dec 2024 14:02:57 +0000
Message-ID: <369039.c2564735181@nixpkgs.nixlore.dev>
In-Reply-To: <369039@nixpkgs.nixlore.dev>
References: <369039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369039#issuecomment-2564735181
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use fetchpatch together with [tihmstar/usbmuxd2#43](https://github.com/tihmstar/usbmuxd2/pull/43) and add a comment with link to the upstream PR

we don't fetch patch unmerged commits anymore as we realized they can get garbage collected, unfortunately. tho this one seems unlikely to require changes from upstream.
