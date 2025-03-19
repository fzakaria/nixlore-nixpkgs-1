From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: Use the `env` attribute to pass environment variables
Date: Wed, 19 Mar 2025 23:15:03 +0000
Message-ID: <359641.c2738485852@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641#issuecomment-2738485852
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we backport this?

This PR is backward-incompatible.

If it is for the backporting of future PRs, some changes need to be re-implemented on the release branch. Considering the inherent compatibility between the `env`-environment-specifying interface with the previous unstructured attribute-to-environment-variable interface, such re-implementation would be quite hacky.
