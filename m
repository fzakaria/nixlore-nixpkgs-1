From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Mon, 07 Jul 2025 08:39:26 +0000
Message-ID: <421115.c3043999108@nixpkgs.nixlore.dev>
In-Reply-To: <421115@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#issuecomment-3043999108
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, upstream just dropped support for pre-standard compilers and switched to c23. I guess I can just upgrade bash version, and drop my patches. https://lists.gnu.org/archive/html/bug-bash/2025-07/msg00005.html

Hmm I read it as dropping non-standard C because it's necessary while updating to c23, i.e. gcc15 isn't a strict requirement.

Anyhow, following the upstream path sounds reasonable to me.
