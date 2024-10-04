From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] podman-desktop: 0.12.0 -> 1.13.2
Date: Fri, 04 Oct 2024 17:00:00 +0000
Message-ID: <343648.c2394129984@nixpkgs.nixlore.dev>
In-Reply-To: <343648@nixpkgs.nixlore.dev>
References: <343648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343648#issuecomment-2394129984
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how any package relying on `prefetch-yarn-deps` could ever build without DNS / fetching from NPM. Isn't it the whole point of the derivation - to fetch packages from registry (and then make sure that SHA is as expected)?
