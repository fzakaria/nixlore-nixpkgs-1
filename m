From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isolate: Add additional outputs included in v2
Date: Sun, 21 Apr 2024 17:32:56 +0000
Message-ID: <305321.c2068143224@nixpkgs.nixlore.dev>
In-Reply-To: <305321@nixpkgs.nixlore.dev>
References: <305321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305321#issuecomment-2068143224
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, this program isn't even usable, because `/usr/local/etc/isolate` doesn't exist. (I suspect it may have become non-working at some point.)

I think I might need to write a proper NixOS module for it.
