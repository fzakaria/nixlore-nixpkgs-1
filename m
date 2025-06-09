From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix, evil-helix: use lambdas instead of `rec` attrs
Date: Mon, 09 Jun 2025 20:30:26 +0000
Message-ID: <413862.r2911276645@nixpkgs.nixlore.dev>
In-Reply-To: <413862@nixpkgs.nixlore.dev>
References: <413862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413862#pullrequestreview-2911276645
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the benefit of this? Presumably using a lambda means we get the final value after any overrides were applied. But if `version` was overridden, then wouldn't `src` need to be overridden as well since the hash would be different?
