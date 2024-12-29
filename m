From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Sun, 29 Dec 2024 23:35:18 +0000
Message-ID: <342633.c2564867186@nixpkgs.nixlore.dev>
In-Reply-To: <342633@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#issuecomment-2564867186
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a fine addition, I'm just very behind on things to review and on holidays (well at least since last week, not since the PR was opened 😅) :) 

After taking a look:
- The logic in the two functions should be deduplicated
- There should be a docs entry for the new functions in the NixOS manual (there's a sections on formats)
