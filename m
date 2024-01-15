From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix getKeyLocations when listsnaps=on
Date: Mon, 15 Jan 2024 14:04:47 +0000
Message-ID: <280296.r1821751965@nixpkgs.nixlore.dev>
In-Reply-To: <280296@nixpkgs.nixlore.dev>
References: <280296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280296#pullrequestreview-1821751965
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change is reasonable. Did cursory check for other `zfs list` in nixpkgs that might have this issue, but none. Zfs tests succeeded locally.

I did try to adjust the zfs test case to make it fail without this change (by setting `listsnaps=on` and creating a snapshot in the encryption test), but was unable to get it to fail.

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
