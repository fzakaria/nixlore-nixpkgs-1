From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openwhisk-cli: init 1.2.0
Date: Fri, 06 Dec 2024 11:20:39 +0000
Message-ID: <341263.r2484464881@nixpkgs.nixlore.dev>
In-Reply-To: <341263@nixpkgs.nixlore.dev>
References: <341263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341263#pullrequestreview-2484464881
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

checkPhase fails with:
> /nix/store/02nnanq5nhkxa97c4yfahmw3rwmza2gf-stdenv-linux/setup: line 1727: getGoDirs: command not found

I am guessing your overriden buildPhase needs to set that
