From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: added .desktop file
Date: Wed, 21 May 2025 21:09:38 +0000
Message-ID: <403012.c2899239106@nixpkgs.nixlore.dev>
In-Reply-To: <403012@nixpkgs.nixlore.dev>
References: <403012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403012#issuecomment-2899239106
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> git-cola> magick: no images found for operation `-resize' at CLI arg 3 @ error/operation.c/CLIOption/5481.
> ```
My bad; the migration from `convert` to `magick` introduced a restriction on the order of the arguments that I didn't catch and verify; this builds properly now
