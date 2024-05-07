From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: package k3s-killall script
Date: Tue, 07 May 2024 03:57:30 +0000
Message-ID: <309099.r2042015065@nixpkgs.nixlore.dev>
In-Reply-To: <309099@nixpkgs.nixlore.dev>
References: <309099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309099#pullrequestreview-2042015065
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This lgtm! I appreciate the testing for it too!

The `sed`ing of the install script is both clever, and seems like it could be fragile if upstream changes that at lot, but we can also just wait and see if it does end up being a maintenance burden

Thank you!

Reviewed-by: euank <euank@users.noreply.github.com>
