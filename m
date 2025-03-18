From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Tue, 18 Mar 2025 18:19:02 +0000
Message-ID: <384323.c2734310537@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2734310537
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's good to know, I guess I'm just mixing this up with my prior experience with guix where unstable packages (marked by a commit rather than a tag) would include a revision count to allow guix to determine which version is newer. Looks like I'm overthinking this. 

Otherwise, yeah this addition looks like it's good enough to fix automatic updating. We'll most likely have to replace this once ruffle hits 1.0 in the near, probably distant future.
