From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: add storageLocation setting
Date: Sat, 26 Oct 2024 19:24:35 +0000
Message-ID: <347597.c2439710410@nixpkgs.nixlore.dev>
In-Reply-To: <347597@nixpkgs.nixlore.dev>
References: <347597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347597#issuecomment-2439710410
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested a very limited version dropping the `DynamicUser`, but think it makes sense to close this PR in favor of https://github.com/NixOS/nixpkgs/pull/350737, and align with Prometheus (and other services offering more configuration).
While `DynamicUser` makes sense for many, it becomes quite challenging to specify more a more complex configuration with it (and relatively static configuration) when the assumptions don't hold.
