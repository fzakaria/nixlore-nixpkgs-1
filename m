From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat-bootstrap: remove ld binaries
Date: Mon, 23 Jun 2025 14:54:45 +0000
Message-ID: <419162.c2996816620@nixpkgs.nixlore.dev>
In-Reply-To: <419162@nixpkgs.nixlore.dev>
References: <419162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419162#issuecomment-2996816620
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe `gnat14Packages.gpr2` suffers from a parallel-make race.  Doesn't seem relevant to this PR really.
