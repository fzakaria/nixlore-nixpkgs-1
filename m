From: "MrMonotone" <MrMonotone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rog-control-center fails to start: NoGlutinConfigs
Date: Mon, 25 Mar 2024 10:02:01 +0000
Message-ID: <271793.c2017630035@nixpkgs.nixlore.dev>
In-Reply-To: <271793@nixpkgs.nixlore.dev>
References: <271793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271793#issuecomment-2017630035
X-GitHub-Login: MrMonotone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No idea, but try it step by step: comment out everything and uncomment one by one to see where it blows...

It breaks on the imports. When I place those paths inside imports in my config it breaks.
