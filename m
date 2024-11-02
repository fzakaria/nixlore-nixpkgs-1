From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove `refs/tags/` from github release `meta.changelog`
Date: Sat, 02 Nov 2024 17:27:23 +0000
Message-ID: <353000.c2453055372@nixpkgs.nixlore.dev>
In-Reply-To: <353000@nixpkgs.nixlore.dev>
References: <353000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353000#issuecomment-2453055372
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, have it your way. Note now that the review requires you to view the whole file. I assume someone will in the future come along and revert the change back to `src.rev` not knowing better.

I left forgejo with `lib.removePrefix` since `rev` is provided as an input to `callPackage`
