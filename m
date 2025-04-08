From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `rev` with `tag`
Date: Tue, 08 Apr 2025 17:44:01 +0000
Message-ID: <396749.c2787212851@nixpkgs.nixlore.dev>
In-Reply-To: <396749@nixpkgs.nixlore.dev>
References: <396749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396749#issuecomment-2787212851
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some preliminary debugging on the eval issue, and `refine` *is* included in the attrpaths superset... so I'm not really sure what's going on here. I have limited testing ability at the moment since the workflow seems to be entirely broken on macOS (I'll fix it eventually, probably a sandbox issue from what I can deduce), but this is very bizarre.

If I'm unable to fix it myself within the next few days, I'll open an issue to track this properly.
