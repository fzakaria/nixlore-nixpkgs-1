From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woodpecker-{agent,cli,server}: 2.8.3 -> 3.0.1, invert deprecation wrapper for woodpecker-cli
Date: Tue, 21 Jan 2025 18:31:17 +0000
Message-ID: <375606.c2605463854@nixpkgs.nixlore.dev>
In-Reply-To: <375606@nixpkgs.nixlore.dev>
References: <375606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375606#issuecomment-2605463854
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is upstream just indecisive

Flip-flopping between using the Debian/Fedora name or the one in their own release artifacts.

> Given that most people use the tarball or other means of installation, it should likely be `woodpecker-cli` instead of `woodpecker` unless this should be breaking change then.

EDIT: sorry @emilylange didn't see you respond before I did.
