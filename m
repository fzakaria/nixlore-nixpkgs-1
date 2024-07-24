From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Wed, 24 Jul 2024 01:11:55 +0000
Message-ID: <328258.c2246668059@nixpkgs.nixlore.dev>
In-Reply-To: <328258@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#issuecomment-2246668059
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

outlines was broken in ff7d46d1202432dff5ea8797d5b893eff3bd434a by an untested version bump, and marked as broken a few days ago when someone noticed.

I fixed and tacked it on to this PR.
