From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Mon, 02 Jun 2025 20:40:07 +0000
Message-ID: <368929.c2932409123@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2932409123
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the suggested changes, but before I squash the commits I wanted to ask for a bit of clarification.

I feel a little concern about removing the platforms, since I believe upstream only supports x86_64-linux. Most of the code should build on aarch64-linux too, but if I remember correctly, there’s a submodule that probably won’t (I’d have to double-check which one). That said, if I’m just overthinking it, I trust your judgement—I don’t mind removing the platforms if you think it’s best. It's already done in the last commit. If you just want to thumbs up react, I'll squash it and call it a day.

On the versioning front: I thought Go modules usually require the pseudo-version convention, but I realize that go-ldk-node is basically just CGO bindings, so I can see an argument for using the unstable versioning here. I've already updated it as suggested and am happy to leave it unless there are objections.
