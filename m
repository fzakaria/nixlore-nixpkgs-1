From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPgrxExtension: mark packages as broken on darwin
Date: Tue, 25 Mar 2025 12:23:40 +0000
Message-ID: <392868.r2713518628@nixpkgs.nixlore.dev>
In-Reply-To: <392868@nixpkgs.nixlore.dev>
References: <392868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392868#pullrequestreview-2713518628
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `pgvecto-rs` and `vectorchord`'s side, this is fine by me. Upstream does not package for darwin, and the builds seem to be [failing](https://hydra.nixos.org/build/293248204/nixlog/2) anyway as you have said, so effectively nothing changes for the packages I maintain.

However, thinking about other packages, I agree that this should be a temporary "solution" until `initdb` is fixed and can run on darwin.
