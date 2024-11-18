From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild output within nixos-enter is confusing
Date: Mon, 18 Nov 2024 19:04:43 +0000
Message-ID: <356432.c2483880509@nixpkgs.nixlore.dev>
In-Reply-To: <356432@nixpkgs.nixlore.dev>
References: <356432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356432#issuecomment-2483880509
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that stc requires no change for this issue.

I still think it would be a good idea for stc to bail if it shouldn't be attempting to switch. It's not uncommon for people to run that script manually.
