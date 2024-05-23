From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Thu, 23 May 2024 02:37:54 +0000
Message-ID: <313760.r2072716088@nixpkgs.nixlore.dev>
In-Reply-To: <313760@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#pullrequestreview-2072716088
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nice, though tbh i'm not a fan of polluting the packages namespace like this. mind if we make this `passthru.baseline` instead?

Reviewed-by: cdmistman <cdmistman@users.noreply.github.com>
