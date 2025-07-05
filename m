From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] update some hashes, and update maintainers list added erkin (me)
Date: Sat, 05 Jul 2025 22:27:41 +0000
Message-ID: <422452.c3040341843@nixpkgs.nixlore.dev>
In-Reply-To: <422452@nixpkgs.nixlore.dev>
References: <422452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422452#issuecomment-3040341843
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel your message is ruder than @alyssais’s; this isn’t acceptable behaviour in Nixpkgs. The original authors @pluiedev and @Tibso should have been pinged from the start, and either this PR should have linked to the (still‐open) PR it consists almost entirely of code from, or a comment should have been left on the old PR linking to this one.

I see that you did not check the PR checklist item linking to the contributing documentation; I encourage you to read the linked documentation, as this PR currently does not meet our basic standards around things like commit messages and commit factoring; we have extensive documentation of our contribution requirements to save the time of both contributors and reviewers.

Although Nixpkgs has no established policy on LLM contributions, I would recommend you disclose the use of LLMs in FOSS contributions as a matter of politeness. Your commit has several errors in it, and reviewers would have to spend time explaining them and helping you fix them. Nixpkgs maintainers are happy to help people learn, but it’s not kind to them to not disclose that such errors may be a result of not fully checking or understanding the output of the tool you used.

(As a trivial example, “Applied `nixpkgs-fmt` for code style consistency.” is not an accurate summary of anything the commit did – its presence in the commit message is worse than if nothing at all was written, because it requires a reviewer to spend time checking whether you did in fact use the wrong formatter and how to correct your misconception. Presumably in this case the misconception was not yours at all, but that is why it is a matter of politeness to disclose that you are submitting tool output that you do not fully understand and cannot explain yourself.)
