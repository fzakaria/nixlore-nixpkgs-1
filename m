From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ida-free: Revert to 8.4
Date: Thu, 10 Jul 2025 16:52:44 +0000
Message-ID: <423644.c3058229268@nixpkgs.nixlore.dev>
In-Reply-To: <423644@nixpkgs.nixlore.dev>
References: <423644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423644#issuecomment-3058229268
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IDA team seems to be interested in re-enabling a licensing workflow that would make it possible for others to distribute their binaries (e.g. accept the license on the program's first launch); hopefully we see that soon so that `requireFile` is no longer necessary.

In the meantime, I think that seems pretty reasonable, and we have figured out an arrangement that works reasonably well for us.
