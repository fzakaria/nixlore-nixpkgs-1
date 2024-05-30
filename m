From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.93.0 -> 0.94.0
Date: Thu, 30 May 2024 12:00:43 +0000
Message-ID: <315618.c2139402200@nixpkgs.nixlore.dev>
In-Reply-To: <315618@nixpkgs.nixlore.dev>
References: <315618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315618#issuecomment-2139402200
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  nushellFull should probably be removed altogether (or, at least, deprecated).

totally forgot about the full version! i've aliased to `nushell` with a warning for now. i think it'd be a good idea to fully remove this closer to the release of 24.11 in a few months

backporting this to 24.05 as well since this isn't a breaking change and stable users can be alerted of the deprecation
