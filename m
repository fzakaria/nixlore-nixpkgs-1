From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver: 9.2.4 -> 9.2.5
Date: Sat, 03 Aug 2024 03:00:38 +0000
Message-ID: <329893.c2266344747@nixpkgs.nixlore.dev>
In-Reply-To: <329893@nixpkgs.nixlore.dev>
References: <329893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329893#issuecomment-2266344747
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VM tests should be skipped on Darwin, but that could go on a separate pull request.

Also, this PR should be backported because all the changes appears to be bug & security fixes.

https://lists.apache.org/thread/drlv2w81gcg9wn2cz7l55pp3dnjtdtwh
https://raw.githubusercontent.com/apache/trafficserver/9.2.x/CHANGELOG-9.2.5
