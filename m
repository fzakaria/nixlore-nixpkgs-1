From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-base: fix compilation
Date: Tue, 23 Jul 2024 23:52:59 +0000
Message-ID: <329452.c2246556721@nixpkgs.nixlore.dev>
In-Reply-To: <329452@nixpkgs.nixlore.dev>
References: <329452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329452#issuecomment-2246556721
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's unclear why "build systems" (CMakes' find_program`) pick up the host executable instead of the build executable.
> 
> This seems related to #318226; cc @paparodeo?

yeah, strict deps is broken for cmake because cmake will pull executable from buiildInputs which is exactly what you don't want. FWIW i stopped working on the PR given all my other stalled PRs i didn't want to spend more time on it just to have it go nowhere.

[edit] if i get a commitment from a committer to review and push it thru i'll resume working on it but am not planning on resuming otherwise.
