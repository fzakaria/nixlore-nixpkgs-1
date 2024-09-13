From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] zfs: 2.2.5 -> 2.2.6
Date: Fri, 13 Sep 2024 13:31:27 +0000
Message-ID: <340382.c2348971829@nixpkgs.nixlore.dev>
In-Reply-To: <340382@nixpkgs.nixlore.dev>
References: <340382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340382#issuecomment-2348971829
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed unexpected. The problem is that 24.05, unlike unstable, does not set an alternative pname for linux-libre. Oy. I’ll have a PR later today.
