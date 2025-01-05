From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Sun, 05 Jan 2025 03:27:17 +0000
Message-ID: <366922.r2530819741@nixpkgs.nixlore.dev>
In-Reply-To: <366922@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#pullrequestreview-2530819741
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. `dev` output has the pkgconfig files and dll files are in the bin folder. Plus, it builds! Thank you for working this kink out.

Reviewed-by: greg-hellings <greg-hellings@users.noreply.github.com>
