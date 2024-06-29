From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: forces etcd to wait for etcd.pem and adds tests
Date: Sat, 29 Jun 2024 04:24:05 +0000
Message-ID: <321339.c2197894449@nixpkgs.nixlore.dev>
In-Reply-To: <321339@nixpkgs.nixlore.dev>
References: <321339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321339#issuecomment-2197894449
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it also safe on apiserver nodes where the etcd service is not colocated?

I do not know how to test/verify that. Any tips?

I did try to add in the `multiNodeTest` using for `machine2` the same logic for testing used for `machine1`, but it did not work because it falsely fails because etcd unit is not present in the `machine2`.
