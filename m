From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: run upsmon as non-root user "nutmon" by default
Date: Fri, 16 Aug 2024 07:12:16 +0000
Message-ID: <318630.c2292953912@nixpkgs.nixlore.dev>
In-Reply-To: <318630@nixpkgs.nixlore.dev>
References: <318630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318630#issuecomment-2292953912
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that we can turn this around; we can make RUN_AS_USER easily configurable, but then the permissions on the config files must automatically follow. I'm not a fan of making them easily diverge.
