From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: remove default systemd dependencies
Date: Tue, 30 Jan 2024 01:50:11 +0000
Message-ID: <284627.r1850090500@nixpkgs.nixlore.dev>
In-Reply-To: <284627@nixpkgs.nixlore.dev>
References: <284627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284627#pullrequestreview-1850090500
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unless there's a reason not to, I think this should still be ordered after `sysinit.target`. I don't really have a strong reason that this *would* be needed, but `sysinit.target` isn't ordered after `sockets.target`, so the issue in the description would still be fixed. It's just a little less risky to loosen the bounds less.
