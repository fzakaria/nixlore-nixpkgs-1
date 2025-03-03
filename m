From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Mon, 03 Mar 2025 13:07:15 +0000
Message-ID: <386167.r2654080143@nixpkgs.nixlore.dev>
In-Reply-To: <386167@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#pullrequestreview-2654080143
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should be fenced behind a `stateVersion` check, and added to the release notes.
