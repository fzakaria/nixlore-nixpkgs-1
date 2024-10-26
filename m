From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: improve lpeg patch for darwin
Date: Sat, 26 Oct 2024 22:08:49 +0000
Message-ID: <351423.c2439750940@nixpkgs.nixlore.dev>
In-Reply-To: <351423@nixpkgs.nixlore.dev>
References: <351423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351423#issuecomment-2439750940
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> question: with this amount of rebuilds, should this PR target staging?

This is a good question.
Usually, for this amount of rebuilds we would target `staging`.
However, considering that they are all vim plugins, we have often merged _neovim changes_ to `master` anyway.
