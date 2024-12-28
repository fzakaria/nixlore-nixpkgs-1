From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schedtool: fix build with gcc 13
Date: Sat, 28 Dec 2024 11:48:10 +0000
Message-ID: <368504.c2564305229@nixpkgs.nixlore.dev>
In-Reply-To: <368504@nixpkgs.nixlore.dev>
References: <368504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368504#issuecomment-2564305229
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might just split it into two function calls and just not have to think about it

That's actually a better approach, but I thought I should make this change as minimal as possible, to avoid vendoring patches for an outdated software.

Ideally we should remove this along with ananicy (not cpp) at some point.
