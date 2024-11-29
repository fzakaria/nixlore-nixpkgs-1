From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: Use the `env` attribute to pass environment variables
Date: Fri, 29 Nov 2024 21:36:39 +0000
Message-ID: <359641.c2508682265@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641#issuecomment-2508682265
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a plan to also move `GOFLAGS` in the future?

It's #359744.

The `[placeholder]` commit puts only the `GOFLAGS` and not other environment variables under `env = {...}` as a proof of concept. Once this PR is merged, I'll rebase #359744, dropping the `[placeholder] ...` commit and put `GOFLAGS` into `env = { ... }` together with other environment variables.
