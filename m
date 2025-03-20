From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Thu, 20 Mar 2025 13:58:58 +0000
Message-ID: <390952.r2702860800@nixpkgs.nixlore.dev>
In-Reply-To: <390952@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#pullrequestreview-2702860800
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reviewed together in a meeting with @hsjobeki. Overall looking fine!

- `_module.freeform` should be renamed to something that clearly indicates what it is
- It should also get some better docs
- Why can't we add `readOnly`? (because `mkMerge` assigns multiple)
- Why is the `default` necessary? (???)
- Clean history
