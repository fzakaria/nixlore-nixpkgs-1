From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: improve readability of meta using "with lib;"
Date: Mon, 13 Jan 2025 20:59:39 +0000
Message-ID: <373548.c2588187339@nixpkgs.nixlore.dev>
In-Reply-To: <373548@nixpkgs.nixlore.dev>
References: <373548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373548#issuecomment-2588187339
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/208242 for a bunch of discussion, https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2182995572 for a general argument against `with`, and https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2286540893 for a pitfall that `meta = with lib;` specifically has run into in practice.

(I personally dislike `with` in all contexts but that’s just me. I think the overall direction of stuff we’ve merged and reviews that have happened are firmly pointed at less `meta = with lib;` though, even though I dislike when people nitpick it in the contributions of others, especially on unrelated changes. I doubt we are going to resolve this by warring PRs, though.)
