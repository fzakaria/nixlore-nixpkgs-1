From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli-extensions: test extensions can be used in az
Date: Sat, 22 Feb 2025 11:11:37 +0000
Message-ID: <383909.c2676151015@nixpkgs.nixlore.dev>
In-Reply-To: <383909@nixpkgs.nixlore.dev>
References: <383909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383909#issuecomment-2676151015
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is okay for Hydra of it's very expensive. But it would be good to have this 

AFAIK hydra won't build tests. They are only built by nixpkgs CI.
As we won't pump all extensions at once, we will only ever run some of these tests at a time.
Even when bumping azure-cli, I don't think CI will run tests for packages that didn't change.
