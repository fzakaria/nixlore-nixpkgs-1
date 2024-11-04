From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: Add rcon paremeters to NixOS module
Date: Mon, 04 Nov 2024 12:30:48 +0000
Message-ID: <352267.r2412901146@nixpkgs.nixlore.dev>
In-Reply-To: <352267@nixpkgs.nixlore.dev>
References: <352267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352267#pullrequestreview-2412901146
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to provide one of the options but not the other? If so, ideally we'd document what that means. If not, perhaps we could do something like `rcon = { password = "..."; bind = "..."; };` so you're forced to specify both or neither. (An alternative would be to use an assertion, but I think the optional submodule approach is nicer.)
