From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Mon, 15 Sep 2025 11:33:59 +0000
Message-ID: <334680.c3291709989@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-3291709989
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fiy i also tried adding `omitIfUndefined` to mkOption. Just out of curiosity to explore the solution space. Which kind of works, but i couldn't find a way to not break lazyness of options.
I need to compare how records handle that in comparison. For example lazyAttrs
