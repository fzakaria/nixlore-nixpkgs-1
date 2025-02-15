From: "fleimgruber" <fleimgruber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] openbb-terminal: init at 3.2.4
Date: Sat, 15 Feb 2025 14:03:50 +0000
Message-ID: <274139.c2660938790@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139#issuecomment-2660938790
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I reported an issue upstream https://github.com/OpenBB-finance/OpenBB/issues/7005 trying their docs.

> I'm personally going to try to use this as a raw python package first to test it out

I tried that just now and got to the same error as in the upstream issue via a local dev env and directly running `uv run --prerelease=allow python openbb_cli/cli.py`.

Did you start on a PR for this already?
