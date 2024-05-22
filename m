From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mesa 24.1
Date: Wed, 22 May 2024 20:18:29 +0000
Message-ID: <306791.c2125675479@nixpkgs.nixlore.dev>
In-Reply-To: <306791@nixpkgs.nixlore.dev>
References: <306791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306791#issuecomment-2125675479
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note, ~~newer versions (direct commits, but this might affect rc5 when it's out) break for me in some local testing~~ *these versions fail to build for nouveau if you're not building the radeonsi driver too it seems (which only happens if you override the package anyway)*, requiring the code from [upstream MR № 26680](https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/26680) (as a patch) to compile.
