From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timidity: fix cross
Date: Sun, 22 Dec 2024 03:08:48 +0000
Message-ID: <366626.c2558312624@nixpkgs.nixlore.dev>
In-Reply-To: <366626@nixpkgs.nixlore.dev>
References: <366626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366626#issuecomment-2558312624
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains-toolbox builds locally for me with and without this patch (wonder if it's racy, and if you redid the `nixpkgs-review` it would build?). cider-2, manaplus, worldofgoo are broken on master, can be ignored.
