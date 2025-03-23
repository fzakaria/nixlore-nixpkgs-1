From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plotext: 5.2.8 -> 5.3.2
Date: Sun, 23 Mar 2025 10:28:48 +0000
Message-ID: <391896.c2746135194@nixpkgs.nixlore.dev>
In-Reply-To: <391896@nixpkgs.nixlore.dev>
References: <391896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391896#issuecomment-2746135194
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff lgtm, happy to merge once we have a clean nixpkgs-review

I just posted one, but IMO it's not ideal if I, as the original contributor, confirms that it works as intended. Might be more meaningful if e.g. you, the maintainer, did? 

tbh I'd love to understand what an approval without a merge communicates here. The diff is literally just a version and hash change. So did you check the hash with e.g. nix-prefetch-url, but refrained from doing a nixpkgs-review? If so, why is that? :)
