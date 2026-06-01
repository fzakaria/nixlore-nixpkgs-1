From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: fix wrap aspell with data-dirs
Date: Mon, 01 Jun 2026 15:30:45 +0000
Message-ID: <411500.c4594071008@nixpkgs.nixlore.dev>
In-Reply-To: <411500@nixpkgs.nixlore.dev>
References: <411500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411500#issuecomment-4594071008
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I agree this breaks aspellWithDicts for many users. I will revert it.

Edit: Sorry, just saw #521876. That's probably a better fix.
