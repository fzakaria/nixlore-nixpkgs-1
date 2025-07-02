From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.systems.equals` is inefficient
Date: Wed, 02 Jul 2025 01:10:35 +0000
Message-ID: <421579.c3025997822@nixpkgs.nixlore.dev>
In-Reply-To: <421579@nixpkgs.nixlore.dev>
References: <421579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421579#issuecomment-3025997822
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @wolfgangwalther @MattSturgeon 

This slightly strengthens my convictions in https://github.com/NixOS/nixpkgs/pull/380005#issuecomment-2816699658. Though it’s worth noting that `lib.systems.equals` is often the wrong thing. I don’t know if `canExecute` is cheaper or more expensive.
