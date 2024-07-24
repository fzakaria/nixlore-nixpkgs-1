From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: use .finalPackage for ease of overriding
Date: Wed, 24 Jul 2024 17:24:42 +0000
Message-ID: <329662.r2197350268@nixpkgs.nixlore.dev>
In-Reply-To: <329662@nixpkgs.nixlore.dev>
References: <329662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329662#pullrequestreview-2197350268
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good and well done for making the diff so small. However, I personally think the final result will look better if you'd replace the `self` usages with `finalAttrs.finalPackage`. I understand that this will enlarge the diff, so probably it will be better to do it after https://github.com/NixOS/nixpkgs/pull/327653 is merged, or perhaps ask the author of https://github.com/NixOS/nixpkgs/pull/327653 to add such a change to their PR.
