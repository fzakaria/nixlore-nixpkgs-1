From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: single entry point for test runners (ofborg, hydra, github actions, etc)
Date: Wed, 14 Feb 2024 16:20:59 +0000
Message-ID: <272591.c1944166459@nixpkgs.nixlore.dev>
In-Reply-To: <272591@nixpkgs.nixlore.dev>
References: <272591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272591#issuecomment-1944166459
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Nixpkgs package set evaluation still need to hijack the `lib` tests?
It creates an impossibly long iteration cycle for working on `lib`.
