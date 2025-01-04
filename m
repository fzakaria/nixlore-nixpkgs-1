From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Sat, 04 Jan 2025 02:53:30 +0000
Message-ID: <368177.c2570020320@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#issuecomment-2570020320
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you checked for any remaining instances of `refs/tags/` on staging/staging-next that weren't present on master?

I assume more will pop up over time, so a couple of repeats would make sense. They will luckily be nowhere near the same scale

> This also needs to be backported to 24.11 to make backports apply cleanly. As mentioned previously though, I think we should wait a few days~a week to see whether any potential issues crop up.

:+1:
