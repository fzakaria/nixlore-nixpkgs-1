From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop explicitly added pythonRelaxDepsHook
Date: Sat, 14 Sep 2024 14:05:18 +0000
Message-ID: <341842.c2351003947@nixpkgs.nixlore.dev>
In-Reply-To: <341842@nixpkgs.nixlore.dev>
References: <341842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341842#issuecomment-2351003947
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Left vllm out since it's broken on master, should be fixed by https://github.com/NixOS/nixpkgs/pull/340321
