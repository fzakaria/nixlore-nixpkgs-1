From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make all version metadata fields configurable
Date: Sat, 23 Nov 2024 03:41:37 +0000
Message-ID: <358296.c2495277039@nixpkgs.nixlore.dev>
In-Reply-To: <358296@nixpkgs.nixlore.dev>
References: <358296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358296#issuecomment-2495277039
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces the obvious problem of "well, what if I want to override something else, like `ANSI_COLOR`?"

Instead of making more and more options for each field in /etc/os-release, we can just override them. I have a [PR open that](https://github.com/NixOS/nixpkgs/pull/351736) does exactly that.
