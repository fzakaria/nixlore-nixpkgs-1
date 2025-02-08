From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-component-tests: Remove top level attribute
Date: Sat, 08 Feb 2025 11:53:22 +0000
Message-ID: <364068.c2645207489@nixpkgs.nixlore.dev>
In-Reply-To: <364068@nixpkgs.nixlore.dev>
References: <364068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364068#issuecomment-2645207489
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless there is some willingness to address this from the HA maintainers I think that this PR should get merged.
There doesn't seem to be any willingness to find a solution, so I suggest these hacks should be removed.

Like I pointed to in [my comment](https://github.com/NixOS/nixpkgs/pull/155060#issuecomment-2533334896) this isn't just inflating build results but also make package searches return packages that are 100% irrelevant for end users.
