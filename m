From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_30: init 1.30.0+k3s1
Date: Mon, 13 May 2024 19:26:07 +0000
Message-ID: <310692.c2108640422@nixpkgs.nixlore.dev>
In-Reply-To: <310692@nixpkgs.nixlore.dev>
References: <310692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310692#issuecomment-2108640422
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build k3s_1_30.passthru.tests.etcd k3s_1_30.passthru.tests.single-node k3s_1_30.passthru.tests.multi-node
