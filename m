From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 20:50:35 +0000
Message-ID: <282377.c1969895843@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1969895843
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised I wasn't clear about what I would want to achieve in the previous message, so here's what I would request:

* Revert all the PRs related to this topic
* Draft a unified PR containing all the changes from the previous PRs (i.e. un-reverting)
* Add, at the very least: release notes mentioning the breaking change, and extensive test cases to identify possible regressions
* Get more than one approval before merging breaking changes with large impact
