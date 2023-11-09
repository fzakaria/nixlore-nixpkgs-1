From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_intel-media-driver_23.1.6_=E2=86=92_23.3.5?=
Date: Thu, 09 Nov 2023 00:52:12 +0000
Message-ID: <266160.c1802993142@nixpkgs.nixlore.dev>
In-Reply-To: <266160@nixpkgs.nixlore.dev>
References: <266160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266160#issuecomment-1802993142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [version] generic version rewriter does not support multiple hashes

The actual issue seems to be this because fetchpatch is used and I didn't know this so far which is surprising to me and I think many do not know this.
