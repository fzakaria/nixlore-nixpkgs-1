From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg: revert defaults to openpgp in 2.4 branch
Date: Thu, 14 Dec 2023 11:46:33 +0000
Message-ID: <262928.c1855699792@nixpkgs.nixlore.dev>
In-Reply-To: <262928@nixpkgs.nixlore.dev>
References: <262928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262928#issuecomment-1855699792
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. And the "not sure" option is to not have GnuPG emit LibrePGP packets by default and cause potential incompatibilities, at least until the dust has settled.

For the record, this patch is at this point in Arch, Fedora, Alpine, and Void (Debian doesn't have 2.4 at all yet). We should follow suit.
