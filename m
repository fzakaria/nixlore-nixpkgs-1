From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lanzaboote-tool: fix mainProgram
Date: Thu, 14 Dec 2023 13:11:01 +0000
Message-ID: <270461.r1781783850@nixpkgs.nixlore.dev>
In-Reply-To: <270461@nixpkgs.nixlore.dev>
References: <270461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270461#pullrequestreview-1781783850
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to expose it like this if it's not actually usable without the stub? Maybe it would make more sense to remove the mainProgram completely -- or otherwise, to provide a flow for using it in this fashion (have `lzbt` inform the user of how they _should_ be using it, but also provide an option for passing a path to the stub as a command-line argument).
