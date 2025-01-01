From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspf2: fix build
Date: Wed, 01 Jan 2025 19:01:45 +0000
Message-ID: <370009.c2567113370@nixpkgs.nixlore.dev>
In-Reply-To: <370009@nixpkgs.nixlore.dev>
References: <370009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370009#issuecomment-2567113370
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is faulty to the source code these includes and linker flags need to be added, defined here:
https://linux.die.net/man/3/dn_expand
