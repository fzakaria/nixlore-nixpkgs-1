From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversionClient: remove vendored swig 3 files; fix build
Date: Tue, 31 Dec 2024 03:41:21 +0000
Message-ID: <369267.c2566106000@nixpkgs.nixlore.dev>
In-Reply-To: <369267@nixpkgs.nixlore.dev>
References: <369267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369267#issuecomment-2566106000
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @paparodeo pysvn seems to be broken now.
> > (accidentally approved, wanted to post a build result for both Darwin systems)
> 
> it was marked as broken in 2021 [e3dbed8](https://github.com/NixOS/nixpkgs/commit/e3dbed8e382b5eb13f72151898c1b4995471a6c4)

and still fails with the same error: `line 1: g++: command not found`. it might be fixable if someone cares but out of the scope of this PR.
