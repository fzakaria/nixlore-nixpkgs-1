From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: accept a list of extraFlags
Date: Mon, 15 Jul 2024 21:11:01 +0000
Message-ID: <327476.c2229446985@nixpkgs.nixlore.dev>
In-Reply-To: <327476@nixpkgs.nixlore.dev>
References: <327476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327476#issuecomment-2229446985
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build k3s.passthru.tests.single-node passthru.tests.multi-node passthru.tests.etcd passthru.tests.auto-deploy
