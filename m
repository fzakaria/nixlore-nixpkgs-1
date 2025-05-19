From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luv: fix `installCheckPhase` on Darwin
Date: Mon, 19 May 2025 07:21:08 +0000
Message-ID: <408569.c2889893755@nixpkgs.nixlore.dev>
In-Reply-To: <408569@nixpkgs.nixlore.dev>
References: <408569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408569#issuecomment-2889893755
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I can't reproduce the 'thread' tests failure anymore. It probably were some intermittent failure. And the message "thread arg not support type 'table' at 1" is always there. So the only thing left is `luajitPackages.luv` package tests.
