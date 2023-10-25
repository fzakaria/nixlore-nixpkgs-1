From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/virtualisation/nixos-containers: add systemCallFilter option, remove null checks
Date: Wed, 25 Oct 2023 17:07:44 +0000
Message-ID: <263222.c1779705882@nixpkgs.nixlore.dev>
In-Reply-To: <263222@nixpkgs.nixlore.dev>
References: <263222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263222#issuecomment-1779705882
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat! Maybe you could do some git-fu to squash all the refactoring commits into a single commit, and place it before the `add systemCallFilter` commit, so you don't need to introduce the null check only to remove it again?

Also, I think it might be a good thing to add it to the pr title. something like `nixos/virtualisation/nixos-containers: add systemCallFilter option, remove null checks` would be nice!
