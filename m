From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 14:08:56 +0000
Message-ID: <380691.c2724814922@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-2724814922
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak if I'm not mistaken, the current updater works just fine.
Am I wrong on this?

If not, then this PR is a proposal to make the updater "better".
Can you please describe the precise benefits of your solution? Speed? UX? others?

Also, if it is currently incapable of updating tree-sitter grammars, it would put us in a weird state where the previous workflow is hindered. This is not desirable.

I don't want to diminish your work. I am in favor of improving our current solution.
However, if this change does not clearly and explicitly win over the status quo, it should be delayed or improved until it is.

Please, consider this post as a demand for clarification, not a refusal.
