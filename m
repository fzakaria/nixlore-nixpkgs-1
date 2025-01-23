From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catboost: use llvm 14 for cuda
Date: Thu, 23 Jan 2025 17:47:56 +0000
Message-ID: <333562.c2610558244@nixpkgs.nixlore.dev>
In-Reply-To: <333562@nixpkgs.nixlore.dev>
References: <333562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333562#issuecomment-2610558244
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is https://github.com/catboost/catboost/issues/2540 still a problem? I tried bumping CUDA to 12 but ran into errors like this

I didn't check but I'd not expect this to change: they use a higher level tool (`yatool`) to generate CMakeLists that hard-code most of the relevant parameters
