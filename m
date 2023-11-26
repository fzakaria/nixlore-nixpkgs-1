From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.0 -> 2.2.1; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Sun, 26 Nov 2023 21:49:13 +0000
Message-ID: <269097.c1826906558@nixpkgs.nixlore.dev>
In-Reply-To: <269097@nixpkgs.nixlore.dev>
References: <269097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269097#issuecomment-1826906558
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree; hopefully the upstream PR to fix will be merged early this week and we can backport then.

In the meantime I’ve opened https://github.com/NixOS/nixpkgs/pull/270275 to change the tunable default only, and it is conflict-free with this PR so either can go first. I’ve closed https://github.com/NixOS/nixpkgs/pull/269465 as well since that doesn’t seem the best course anymore. This PR has also been updated to resolve merge conflicts with master.
