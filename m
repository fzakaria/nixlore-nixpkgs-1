From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add forceWayland flag
Date: Sat, 12 Jul 2025 07:25:54 +0000
Message-ID: <424521.r3012795987@nixpkgs.nixlore.dev>
In-Reply-To: <424521@nixpkgs.nixlore.dev>
References: <424521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424521#pullrequestreview-3012795987
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In general I am against turning on features that are not already default upstream, especially in this case that it would result in inconsistent experience (e.g. only work in Idea).

If you want to add this as a flag for the derivation it is more ok-ish though.
