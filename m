From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Thu, 16 Oct 2025 19:54:52 +0000
Message-ID: <347965.c3412624410@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-3412624410
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speaking of this, LOCPATH is only respected for non-setuid binaries. Is this behavior being respected for our patched-in LOCALE_ARCHIVE env variable too?

I reported this and it was fixed in https://github.com/NixOS/nixpkgs/pull/407951.
