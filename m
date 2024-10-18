From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualisation: additional configuration options
Date: Fri, 18 Oct 2024 23:56:20 +0000
Message-ID: <349537.r2379124927@nixpkgs.nixlore.dev>
In-Reply-To: <349537@nixpkgs.nixlore.dev>
References: <349537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349537#pullrequestreview-2379124927
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice addition. I haven't reviewed this module before so I would appreciate if someone could take over, but I've had a look.
It would help me to have tests for this. In particular the hardcoding of `networks` defaults doesn't seem particularly robust to me.
