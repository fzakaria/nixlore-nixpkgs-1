From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 00:16:29 +0000
Message-ID: <335579.c2295451457@nixpkgs.nixlore.dev>
In-Reply-To: <335579@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#issuecomment-2295451457
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm of two minds about this PR.

On the one hand, I like the way that `applyPatches` is separated from the `patchPhase`. I like the way it's upgraded with arrays and all.

On the other hand, as a reviewer, I don't like how it's harder to validate which patches get applied. I _like_ that I can be assured that adding a patch means I get a cue in the `.nix` file.

Adding a patch file and "magically" having it be applied feels not great to me.

Maybe my intuition is off here. I'd love to here from others.
