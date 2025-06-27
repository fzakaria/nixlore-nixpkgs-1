From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.chrischinchilla.vscode-pandoc: 0.4.8 -> 0.6.2
Date: Fri, 27 Jun 2025 13:17:25 +0000
Message-ID: <420443.c3013053963@nixpkgs.nixlore.dev>
In-Reply-To: <420443@nixpkgs.nixlore.dev>
References: <420443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420443#issuecomment-3013053963
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh it's doing the thing where it opens a the same PR after the last one was merged: https://github.com/NixOS/nixpkgs/pull/420122

Guess I have to do some more troubleshooting.

(This doesn't cause any issues except opening completely unnecessary PRs and adding empty commits if they get merged, so this should be fixed but it's not *terribly* bad)

Update: Yea that was a stupid bug. Fixed in https://github.com/PandapipBot/PandapipBot/commit/4ac46fa8ebffddb687025a1faea018c39ab6cac4
