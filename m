From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libtorrent-rasterbar-1_2_x
Date: Tue, 18 Feb 2025 14:28:14 +0000
Message-ID: <375940.c2665877002@nixpkgs.nixlore.dev>
In-Reply-To: <375940@nixpkgs.nixlore.dev>
References: <375940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375940#issuecomment-2665877002
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by boost187. See https://github.com/arvidn/libtorrent/issues/7796.

The only use-site of libtorrent-rasterbar-1_2_x in nixpkgs is `tribler`, but that recently updated to v2 (https://github.com/Tribler/tribler/pull/8371). Maybe we could try to apply https://github.com/Tribler/tribler/commit/9388f4aa0e75c58ef85aa9510fa709b3dd77fe43?

@xvapx @mkg20001
