From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: fix cross compilation
Date: Sat, 30 Nov 2024 12:46:38 +0000
Message-ID: <360359.r2470900028@nixpkgs.nixlore.dev>
In-Reply-To: <360359@nixpkgs.nixlore.dev>
References: <360359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360359#pullrequestreview-2470900028
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't even know our FHS builder could be cross-compiled; neat.

This looks like an obvious oversight and should work in all the other cases too.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
