From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.30.0+k3s1 -> 1.30.1+k3s1
Date: Sat, 01 Jun 2024 01:56:08 +0000
Message-ID: <316291.c2143213456@nixpkgs.nixlore.dev>
In-Reply-To: <316291@nixpkgs.nixlore.dev>
References: <316291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316291#issuecomment-2143213456
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build k3s_1_30.passthru.tests.etcd k3s_1_30.passthru.tests.single-node k3s_1_30.passthru.tests.multi-node
