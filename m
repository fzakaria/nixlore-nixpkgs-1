From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ejabberd: ensure erlang cookie is made
Date: Thu, 30 Nov 2023 22:12:55 +0000
Message-ID: <269908.c1834644570@nixpkgs.nixlore.dev>
In-Reply-To: <269908@nixpkgs.nixlore.dev>
References: <269908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269908#issuecomment-1834644570
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce it on master 50% of the time with `stress`, not once with this PR. Did 10 runs
