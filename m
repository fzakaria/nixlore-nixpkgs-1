From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sat, 05 Apr 2025 14:10:10 +0000
Message-ID: <395817.c2780741897@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2780741897
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why this is an either-or?

This PR makes the package match what the module is overriding it to be and removes the module override, the other PR adds tests.

If you merge the other PR without this one, Hydra is now building `cosmic-comp` twice (four times if you consider all architectures, and eight times if the module ends up in the 25.05 release as-is).
