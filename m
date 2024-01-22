From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Borgbackup timer doesn't depend on network-online.target
Date: Mon, 22 Jan 2024 05:25:37 +0000
Message-ID: <282640.c1903282837@nixpkgs.nixlore.dev>
In-Reply-To: <282640@nixpkgs.nixlore.dev>
References: <282640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282640#issuecomment-1903282837
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, that's a dynamically generated config that got missed by our grepping, and is not tested in a NixOS test, so it simply slipped through the cracks.
