From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix missing ipv6 support (again)
Date: Mon, 24 Jun 2024 04:45:34 +0000
Message-ID: <322012.c2185595767@nixpkgs.nixlore.dev>
In-Reply-To: <322012@nixpkgs.nixlore.dev>
References: <322012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322012#issuecomment-2185595767
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/RsyncProject/rsync/compare/v3.2.7...v3.3.0, it does indeed seem to be missing `fd268fc9c2a46edfcb5bc5cb218bf63153701054` which introduced this fix upstream.

My apologies for the regression, I'd assumed a point in time release methodology instead of picking commits into a release.
