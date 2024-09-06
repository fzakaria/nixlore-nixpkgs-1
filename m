From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] langchain{-community,core,text-splitters}: update
Date: Fri, 06 Sep 2024 20:39:50 +0000
Message-ID: <340049.c2334777944@nixpkgs.nixlore.dev>
In-Reply-To: <340049@nixpkgs.nixlore.dev>
References: <340049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340049#issuecomment-2334777944
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/340036#issuecomment-2334597102, were you suggesting to add `langchain-core` to the update script of `langgraph` ?
`langchain-core` [already has a custom update script](https://github.com/NixOS/nixpkgs/blob/5f4c0543d2e76a091465335bad84d8702a593124/pkgs/development/python-modules/langchain-core/default.nix#L84-L87).
