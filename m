From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Wed, 29 Jan 2025 14:48:52 +0000
Message-ID: <377439.c2621863886@nixpkgs.nixlore.dev>
In-Reply-To: <377439@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#issuecomment-2621863886
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So let's rename to rocq-core and see in a further PR how we could get a rocq-prover metapackage (still a bit unclear to me but maybe it's just a matter of having something with `propagatedBuildInputs = [ rocq-core stdlib ]`).
