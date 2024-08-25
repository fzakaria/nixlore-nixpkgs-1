From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_xen: sync with xen meta attributes
Date: Sun, 25 Aug 2024 16:52:44 +0000
Message-ID: <337253.c2308923446@nixpkgs.nixlore.dev>
In-Reply-To: <337253@nixpkgs.nixlore.dev>
References: <337253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337253#issuecomment-2308923446
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with just adding the maintainers is that the package still appears maintained if Xen is unmaintained. This will be the case for EOL versions of Xen, such as 4.16 in December. For those versions, the usual maintainer list needs to be removed.
