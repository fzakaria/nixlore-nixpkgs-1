From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add ilbc options
Date: Wed, 14 Aug 2024 13:25:22 +0000
Message-ID: <334478.c2288739345@nixpkgs.nixlore.dev>
In-Reply-To: <334478@nixpkgs.nixlore.dev>
References: <334478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334478#issuecomment-2288739345
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one of the main use-cases for obsolete codec support is being able to decode it (and e.g. encoding them in modern formats).

I once needed to decode some old obsolete format used in some old game before and remember it being a PITA; needing to compile an extraction and decoding tool long before I was comfortable doing that.

I don't know this format but anyone who has files in this format now or in the future will want this patch to have landed.

This one doesn't look very complex or large, so I welcome its addition.
