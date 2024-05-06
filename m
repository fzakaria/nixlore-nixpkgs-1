From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: add options for registering services
Date: Mon, 06 May 2024 20:19:03 +0000
Message-ID: <309084.c2096835231@nixpkgs.nixlore.dev>
In-Reply-To: <309084@nixpkgs.nixlore.dev>
References: <309084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309084#issuecomment-2096835231
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I see.

I have an internal/private abstraction/module that also has static consul service registration and additionally spawns envoy sidecars if needed, so I might be a bit out of touch here.

But I am also in the progress of migrating away from consul, so uhmm

I am afraid I shouldn't review this because of that.

Pinging the consul (package) maintainers, in hope they have time for the consul module:
@adamcstephens @pradeepchhetri @vdemeester @nh2 @techknowlogick
