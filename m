From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmangler: init at 1.5-unstable-2019-07-24
Date: Sun, 03 Mar 2024 11:55:10 +0000
Message-ID: <290233.c1975135253@nixpkgs.nixlore.dev>
In-Reply-To: <290233@nixpkgs.nixlore.dev>
References: <290233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290233#issuecomment-1975135253
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This code related to tests must be implemented in `package.nix`?

yes -- just add it to the derivation just above the `meta` section. you'll need to use the finalAttrs pattern as well as add `testers` to the arguments.  there are lots of examples in nixpkgs if you recursive grep for `passthru.tests.version`
