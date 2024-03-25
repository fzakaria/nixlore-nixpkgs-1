From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: remove TZ environment variable due to timezone bug
Date: Mon, 25 Mar 2024 17:05:27 +0000
Message-ID: <298131.c2018488129@nixpkgs.nixlore.dev>
In-Reply-To: <298131@nixpkgs.nixlore.dev>
References: <298131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298131#issuecomment-2018488129
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be in favour of manually migrating xivlauncher (this was already done for at least one package, in #295796). There doesn't appear to be progress on the automated move, and it's particularly useful for xivlauncher updates to get merged promptly, since the game can update and require a launcher update with no notice.

If we migrate soon, we should even be able to auto-merge backports to 24.05!
