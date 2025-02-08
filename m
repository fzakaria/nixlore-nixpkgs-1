From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-slicer: Don't show update dialog by default
Date: Sat, 08 Feb 2025 22:03:09 +0000
Message-ID: <378396.c2645959684@nixpkgs.nixlore.dev>
In-Reply-To: <378396@nixpkgs.nixlore.dev>
References: <378396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378396#issuecomment-2645959684
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied SuperSandro's suggestions. It segfaulted when I tried to run it, but worked when I applied the workaround from https://github.com/NixOS/nixpkgs/issues/366299#issuecomment-2613745185 so not an issue with this change.
