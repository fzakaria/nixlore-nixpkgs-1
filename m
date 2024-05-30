From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_29: 1.29.4+k3s1 -> 1.29.5+k3s1
Date: Thu, 30 May 2024 20:31:52 +0000
Message-ID: <315957.c2140817784@nixpkgs.nixlore.dev>
In-Reply-To: <315957@nixpkgs.nixlore.dev>
References: <315957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315957#issuecomment-2140817784
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build k3s_1_29.passthru.tests.etcd k3s_1_29.passthru.tests.single-node k3s_1_29.passthru.tests.multi-node
