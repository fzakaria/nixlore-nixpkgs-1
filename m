From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: use electron_36 as required by upstream
Date: Sun, 06 Jul 2025 10:40:20 +0000
Message-ID: <422852.r2991148650@nixpkgs.nixlore.dev>
In-Reply-To: <422852@nixpkgs.nixlore.dev>
References: <422852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422852#pullrequestreview-2991148650
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is "required" by upstream. Since we've packaged Vesktop, we have never really tried to keep in step with the Electron version used upstream, as it seems to just be whatever is the latest version

> Fixes #422842

I'm also not sure this is a Vesktop-specific issue, since AFAIK Vesktop does little to nothing to even touch this functionality. It's much more likely this is an edge case with Electron 35 and Discord (which keep in mind isn't at all meant to be running on these newer versions), and I'd imagine at least *some* other applications

I don't see much reason to merge this over waiting for the tree-wide default to be bumped in https://github.com/NixOS/nixpkgs/pull/422425
