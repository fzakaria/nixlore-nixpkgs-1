From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: fix build failure on darwin
Date: Mon, 27 May 2024 17:17:11 +0000
Message-ID: <315141.c2133852373@nixpkgs.nixlore.dev>
In-Reply-To: <315141@nixpkgs.nixlore.dev>
References: <315141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315141#issuecomment-2133852373
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gosh. Yeah now the diff is all the master commits that haskell-updates lack behind. Version control is fun. Maybe you can keep master as base for now. I think maybe @sternenseemann will be OK with us merging this to the master? I'm not sure about how many rebuilds that could cause.

If not then maybe new branch based on haskell-updates and cherry-pick the comment on top of that? That's probably what I would do.
