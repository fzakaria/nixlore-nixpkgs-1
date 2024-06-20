From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration tests: Re-enable for macOS
Date: Thu, 20 Jun 2024 06:50:54 +0000
Message-ID: <303597.c2179944929@nixpkgs.nixlore.dev>
In-Reply-To: <303597@nixpkgs.nixlore.dev>
References: <303597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2179944929
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know... but the current in-between state on hydra.nixos.org is sometimes delaying channels by a couple days (unless someone cancels the builds first).  As I don't see a fix incoming, I suppose we'll have to disable them somehow, maybe by setting `meta.hydraPlatforms` explicitly.
