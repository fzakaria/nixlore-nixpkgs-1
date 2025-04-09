From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Wed, 09 Apr 2025 15:22:06 +0000
Message-ID: <397129.c2790099794@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2790099794
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild count is huge. As it stands, I am running a `nixpkgs-review` on all *new* packages to verify the change is in a sane state. Then (I didn't realise a lot of the packages needed rebuilding because of this, as in theory nothing depends on a *new* package yet, right?) I suppose I'll move this over to `staging`?
