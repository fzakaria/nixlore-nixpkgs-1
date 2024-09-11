From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add unrar license and use
Date: Wed, 11 Sep 2024 11:57:37 +0000
Message-ID: <341115.c2343468019@nixpkgs.nixlore.dev>
In-Reply-To: <341115@nixpkgs.nixlore.dev>
References: <341115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341115#issuecomment-2343468019
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking this up!

Thinking more on the discussion in #328698, I do think that there's actually a matryoshka of two licenses here:

1. The full license, which is the one that the original UnRAR source code comes with, and which includes the problematic "you must remove UnRAR files from your storage devices" clause;
2. Just the 2nd paragraph, which is less burdened.

Some projects have elected to include the code only along with the 2nd paragraph, which does not reference the rest of the license, so it wouldn't be quite correct to lump them together.

Notably, the "2nd paragraph only" variation does look like it should allow redistribution without issues.
