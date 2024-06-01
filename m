From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: 3.5.13 -> 3.5.14
Date: Sat, 01 Jun 2024 21:32:54 +0000
Message-ID: <316513.c2143597207@nixpkgs.nixlore.dev>
In-Reply-To: <316513@nixpkgs.nixlore.dev>
References: <316513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316513#issuecomment-2143597207
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test etcd etcd-cluster
@ofborg build k3s.passthru.tests.etcd
