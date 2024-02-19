From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: make supportedFilesystems an attrset
Date: Mon, 19 Feb 2024 10:48:25 +0000
Message-ID: <289856.c1952184178@nixpkgs.nixlore.dev>
In-Reply-To: <289856@nixpkgs.nixlore.dev>
References: <289856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289856#issuecomment-1952184178
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have not evaluated any of it, or ran any builds or output from it.

we've since run the `installer` test set and verified that no new failures appear. we've also built an sd image with a non-`no-zfs` variant and disabled zfs explicitly using this, and things worked fine. :)
