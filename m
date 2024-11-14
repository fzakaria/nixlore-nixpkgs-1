From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 14 Nov 2024 20:50:25 +0000
Message-ID: <332699.c2477384330@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#issuecomment-2477384330
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to test this properly before it's merged. I have an in-progress test-deployment, and the module has only been in a "looks good overall" state for ~2 weeks.

I'm not sure how much it has been tested by others, so maybe the interfaces are good, but if we're not sure I think it's better to miss the release cycle, and not have to mess it up too much with `mkRemovedOptionModule` and such if any UX improvements would be wanted otherwise.
