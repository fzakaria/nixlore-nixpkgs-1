From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix missing atomic ops errors on risc-v
Date: Fri, 17 Nov 2023 10:00:42 +0000
Message-ID: <268067.r1736511721@nixpkgs.nixlore.dev>
In-Reply-To: <268067@nixpkgs.nixlore.dev>
References: <268067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268067#pullrequestreview-1736511721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not excited about carrying a gcc patch simply in order to eliminate `LDFLAGS` from a few packages.

It looks like this patch didn't make it into gcc 13.2, so if there is a workaround (which there is) we should be using the workaround instead until this patch shows up in a release.  Generally we ship merged-but-unreleased patches only when there is no alternative available.
