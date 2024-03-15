From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] k3s: fix update script for 1.26, 1.27
Date: Fri, 15 Mar 2024 14:10:53 +0000
Message-ID: <296155.c1999753671@nixpkgs.nixlore.dev>
In-Reply-To: <296155@nixpkgs.nixlore.dev>
References: <296155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296155#issuecomment-1999753671
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build k3s_1_27.passthru.tests.single-node k3s_1_27.passthru.tests.multi-node k3s_1_27.passthru.tests.etcd k3s_1_26.passthru.tests.single-node k3s_1_26.passthru.tests.multi-node k3s_1_26.passthru.tests.etcd
