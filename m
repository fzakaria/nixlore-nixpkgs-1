From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bootspec: do not render initrd secrets needlessly
Date: Mon, 08 Jan 2024 10:39:37 +0000
Message-ID: <278609.c1880753177@nixpkgs.nixlore.dev>
In-Reply-To: <278609@nixpkgs.nixlore.dev>
References: <278609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278609#issuecomment-1880753177
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So just to be clear: 
1) This only affect users following the `unstable` channel
2) That wish to downgrade to nixpkgs versions before this change (you can still change generation via the boot menu)

If you still want to do that what you can do is indeed delete all generations from *after* that change.
