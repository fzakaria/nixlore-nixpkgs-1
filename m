From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: init
Date: Tue, 23 Jul 2024 15:59:06 +0000
Message-ID: <327184.c2245636371@nixpkgs.nixlore.dev>
In-Reply-To: <327184@nixpkgs.nixlore.dev>
References: <327184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327184#issuecomment-2245636371
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there is a merge conflict, please address it so i can test this. The merge conflict is why the linux runners failed. Darwin builders [take ages](https://ofborg.org/prometheus/graph?g0.expr=ofborg_queue_builder_waiting{arch!%3D%22aarch64-darwin-lowprior%22%2Carch!%3D%22x86_64-darwin-lowprior%22}+or+ofborg_queue_evaluator_waiting&g0.tab=0&g0.display_mode=lines&g0.show_exemplars=0&g0.range_input=2w) but can be ignored for nixos test
