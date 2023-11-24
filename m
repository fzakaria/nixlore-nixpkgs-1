From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Fri, 24 Nov 2023 14:35:09 +0000
Message-ID: <269452.c1825759681@nixpkgs.nixlore.dev>
In-Reply-To: <269452@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#issuecomment-1825759681
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note we might not be completely out of the woods with zfs v2.1 as far as corruption issues go, as it's _also_ affected (see https://github.com/openzfs/zfs/issues/15533). There's a (very new) PR allegedly fixing it.

Best summary of recent open corruption issues I could find: https://github.com/openzfs/zfs/issues/15526#issuecomment-1825113314

And I've completely lost track as to what workaround applies to which zfs version..
