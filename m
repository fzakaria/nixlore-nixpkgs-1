From: "antholeole" <antholeole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: restore the ability to find ambient programs
Date: Mon, 12 Aug 2024 22:11:35 +0000
Message-ID: <333642.c2284989838@nixpkgs.nixlore.dev>
In-Reply-To: <333642@nixpkgs.nixlore.dev>
References: <333642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333642#issuecomment-2284989838
X-GitHub-Login: antholeole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for breaking, thanks for the fix :/ let me take a look and double check. If it does work fine, I'll submit a PR to remove the PATH change. 

> LGTM. (This should really not be in `share`…)

@emilazy I'm curious about this comment: what does "this" refer to in the comment?  Are we claiming that hop-kak does not belong in `share/kak/bin`? If we can think of a better place to put it, I'd be happy to move it.
