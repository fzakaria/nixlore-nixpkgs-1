From: "KNOXDEV" <KNOXDEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: NAUTILUS_4_EXTENSION_DIR not set when core-utilities.enable = false;
Date: Wed, 03 Dec 2025 00:05:11 +0000
Message-ID: <378139.c3604456180@nixpkgs.nixlore.dev>
In-Reply-To: <378139@nixpkgs.nixlore.dev>
References: <378139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378139#issuecomment-3604456180
X-GitHub-Login: KNOXDEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this today on NixOS Stable (25.11) and it was difficult for me to track this issue down. I understand there is a PR for the Nautilus module that was planned to address this but it's (seemingly) seen no progress for over a year. 

In the meantime, I believe the mentioned modification would be an effective stop-gap solution:
> Setting it whenever gnome is true and nautilus is installed

Would a PR with the above change be approved?
