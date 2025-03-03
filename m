From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackvoxel: init at 2.5
Date: Mon, 03 Mar 2025 15:35:17 +0000
Message-ID: <386453.c2694788222@nixpkgs.nixlore.dev>
In-Reply-To: <386453@nixpkgs.nixlore.dev>
References: <386453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386453#issuecomment-2694788222
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The software seems to be unmaintained (last update 2 years ago, with Github issues not being addressed since 2019), I would strongly suggest not to include this in `nixpkgs`, as it may become a maintenance issue going forward.

I don't think 2 years is such a long time as to exclude it. It successfully builds and is playable on modern systems and I'd guess this will be the case in the foreseeable future. Even if it will become a maintenance issue, then dropping it will be easy since it's not a library that may have dependents and given that it's a game it won't break anyone's production systems.

Also, there exist recent merges of games with even worse track record regarding maintenance, e.g., #380682 which had no commits for 5 years.
