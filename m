From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 18.2.4 -> 19.2.0
Date: Sat, 28 Sep 2024 02:45:54 +0000
Message-ID: <344993.c2380373704@nixpkgs.nixlore.dev>
In-Reply-To: <344993@nixpkgs.nixlore.dev>
References: <344993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344993#issuecomment-2380373704
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build currently failing with:
```
ERROR: Could not find a version that satisfies the requirement MarkupSafe<2.2,>=2.1.3 (from versions: none)
ERROR: No matching distribution found for MarkupSafe<2.2,>=2.1.3
```
even though I've added `markupsafe` to the Python dependencies.

Help would be appreciated here!
