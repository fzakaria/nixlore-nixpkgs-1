From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.30.0+k3s1 -> 1.30.1+k3s1
Date: Sat, 01 Jun 2024 02:01:51 +0000
Message-ID: <316291.c2143215593@nixpkgs.nixlore.dev>
In-Reply-To: <316291@nixpkgs.nixlore.dev>
References: <316291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316291#issuecomment-2143215593
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build k3s_1_30.passthru.tests.etcd k3s_1_30.passthru.tests.single-node k3s_1_30.passthru.tests.multi-node

Just want to make sure I am not missing something, isn't ofborg automatically running these as well? 

https://github.com/NixOS/nixpkgs/pull/316291/checks?check_run_id=25674634953
