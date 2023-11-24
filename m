From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: backport patches for block cloning tunable and default disable; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Fri, 24 Nov 2023 02:16:01 +0000
Message-ID: <269465.c1825068865@nixpkgs.nixlore.dev>
In-Reply-To: <269465@nixpkgs.nixlore.dev>
References: <269465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269465#issuecomment-1825068865
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release is still exposed to a different issue https://github.com/openzfs/zfs/issues/15533#issuecomment-1824963319. Although it does not appear to result in any corrupted data.
