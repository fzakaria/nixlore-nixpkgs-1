From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 05:16:01 +0000
Message-ID: <307833.c2084397646@nixpkgs.nixlore.dev>
In-Reply-To: <307833@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#issuecomment-2084397646
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I stopped commenting the final commit at some point because there were too many seemingly-unrelated unexplained changes. Please make atomic commits.

First: Thank you for taking your time reviewing!

The changes do concern non-darwin, since (e.g. the inclusion of sse2neon or materialx) can be used in the non-darwin build, too. Ijust  worked on this with both in mind and didn't see any reason to not include it in the non-darwin build, too. 

But of course this should go into a seperate commit. I'll work through your comments and split the blender commit into seperate ones.
