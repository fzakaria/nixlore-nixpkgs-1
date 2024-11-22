From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evaluated: introduce nixpkgs package list evaluation as a package
Date: Fri, 22 Nov 2024 01:13:32 +0000
Message-ID: <357934.c2492671785@nixpkgs.nixlore.dev>
In-Reply-To: <357934@nixpkgs.nixlore.dev>
References: <357934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357934#issuecomment-2492671785
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation to have this in nixpkgs? It feels to me like this is more like something you would define downstream, but maybe I'm missing something?

It's more like an experiment to allow parallelization of nixpkgs evaluation for ofborg, nixpkgs-review and stuff like that.

It's kinda slow tho, like almost 10 minutes for a full nixpkgs evaluation but the data is nice!
