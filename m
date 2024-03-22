From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Fri, 22 Mar 2024 01:44:49 +0000
Message-ID: <293838.c2014164068@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2014164068
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `src.gitRepoUrl` is specific to git, undocumented, only set by certain fetchers, and not designed to be overridden by package maintainers.

Ehr, the same can be said about `src.meta.homepage`. 

Indeed all fetchers are underdocumented, and [the chapter about fetchers](https://nixos.org/manual/nixpkgs/unstable/#chap-pkgs-fetchers) says nothing about meta attributes from `src`.
