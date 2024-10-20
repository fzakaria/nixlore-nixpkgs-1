From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 1.117.0 -> 1.118.1
Date: Sun, 20 Oct 2024 04:23:40 +0000
Message-ID: <348890.c2424569276@nixpkgs.nixlore.dev>
In-Reply-To: <348890@nixpkgs.nixlore.dev>
References: <348890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348890#issuecomment-2424569276
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why did people approve even though immich-machine-learning doesn't even build?
> 
> haha it never built for me with cuda, so I've it disabled.

Did you try overriding `onnxruntime` with `onnxruntime-gpu`?
