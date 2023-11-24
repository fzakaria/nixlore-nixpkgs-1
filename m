From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Fri, 24 Nov 2023 14:44:24 +0000
Message-ID: <269452.c1825771172@nixpkgs.nixlore.dev>
In-Reply-To: <269452@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#issuecomment-1825771172
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note we might not be completely out of the woods with zfs v2.1 as far as corruption issues go, as it's _also_ affected (see [openzfs/zfs#15533](https://github.com/openzfs/zfs/issues/15533)). There's a (very new) PR allegedly fixing it.
> 
> Best summary of recent open corruption issues I could find: [openzfs/zfs#15526 (comment)](https://github.com/openzfs/zfs/issues/15526#issuecomment-1825113314)
> 
> And I've completely lost track as to what workaround applies to which zfs version..

I pulled the fix in the upcoming push I am going to do.
