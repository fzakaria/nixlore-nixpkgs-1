From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: warn about buildFlags only when using buildPhase provided by buildGoModule
Date: Thu, 18 Apr 2024 15:25:24 +0000
Message-ID: <298847.c2064226438@nixpkgs.nixlore.dev>
In-Reply-To: <298847@nixpkgs.nixlore.dev>
References: <298847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298847#issuecomment-2064226438
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump onto `master` and resolve merge conflicts. (Cc: @wegank )

Add a commit that moves `GOFLAGS`-related warnings where the specification is made.

@katexochen Could you help me take a look again?
