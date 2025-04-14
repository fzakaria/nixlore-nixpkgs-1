From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stub-ld: disable 32-bit stub ld on 64-bit systems
Date: Mon, 14 Apr 2025 05:43:11 +0000
Message-ID: <398449.c2800532517@nixpkgs.nixlore.dev>
In-Reply-To: <398449@nixpkgs.nixlore.dev>
References: <398449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398449#issuecomment-2800532517
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some categories of programs for which 32bit binaries are still somewhat common to want to run, such as games.

However, as a temporary measure, this seems reasonable.
