From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Sat, 01 Jun 2024 12:38:44 +0000
Message-ID: <295155.c2143434467@nixpkgs.nixlore.dev>
In-Reply-To: <295155@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#issuecomment-2143434467
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Touching the 24.05 release notes after release is sadly a no-go, please move the note to 24.11.

To lessen the maintenance burden we could merge this, then backport `hareHook` while not backporting the removal of the setup hook in `hare`, making the both ways still work on 24.05.
