From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: fix cross compilation
Date: Sun, 07 Apr 2024 10:03:30 +0000
Message-ID: <298001.c2041403023@nixpkgs.nixlore.dev>
In-Reply-To: <298001@nixpkgs.nixlore.dev>
References: <298001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298001#issuecomment-2041403023
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone running with this PR, and uses an openpgp smartcard or yubikey? I can't tell quite what's going on but `gpg --card-status` is hanging for me, regardless of if the card is inserted...

EDIT: I don't have any idea what was going on but I have no issues after rebooting into the same generation.
