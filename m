From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-reader: init at 0-unstable-2025-08-29
Date: Sun, 07 Sep 2025 14:43:16 +0000
Message-ID: <418857.c3263823489@nixpkgs.nixlore.dev>
In-Reply-To: <418857@nixpkgs.nixlore.dev>
References: <418857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418857#issuecomment-3263823489
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try building this before pushing?

Not really, I was just updating a bunch of PRs. I am going to update the dependencies and installation now.

> Also, since you seem to be adding new first-party cosmic packages, could you close this PR and add `cosmic-reader` in https://github.com/NixOS/nixpkgs/pull/440950?

I am adding a new package on #440950, because it is complete, and will probably be included in the new `cosmic-epoch` beta. `cosmic-reader` is currently not complete, and will probably not be included in the beta. So I will keep these separate, unless they include `cosmic-reader` in the beta.
