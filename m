From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.0 -> 2.2.1; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Thu, 23 Nov 2023 13:51:01 +0000
Message-ID: <269097.c1824472888@nixpkgs.nixlore.dev>
In-Reply-To: <269097@nixpkgs.nixlore.dev>
References: <269097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269097#issuecomment-1824472888
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu Unfortunately at least one person [indicated](https://github.com/openzfs/zfs/issues/15533#issuecomment-1823839838) that tunable did not fix the errors they saw.

For me personally, I’m switching to 2.2.0 with patches to disable block cloning only. We could do the same.
