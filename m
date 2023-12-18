From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-in-initrd: systemd-makefs only added if autoFormat = yes
Date: Mon, 18 Dec 2023 23:18:27 +0000
Message-ID: <274310.c1861842634@nixpkgs.nixlore.dev>
In-Reply-To: <274310@nixpkgs.nixlore.dev>
References: <274310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274310#issuecomment-1861842634
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, I don't mind adding it unconditionally. It's a negligible size increase, and I think there's ways to trigger its use on the cmdline anyway.
