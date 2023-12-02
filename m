From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.zope-configuration: fix eval without aliases
Date: Sat, 02 Dec 2023 18:52:33 +0000
Message-ID: <271724.c1837227670@nixpkgs.nixlore.dev>
In-Reply-To: <271724@nixpkgs.nixlore.dev>
References: <271724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271724#issuecomment-1837227670
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I verified building without aliases enabled locally, and this change fixed it.

OfBorg still showing the same eval error as before is likely irrelevant.
