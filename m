From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Also count added packages as rebuilds
Date: Fri, 06 Dec 2024 00:29:39 +0000
Message-ID: <361206.c2521813630@nixpkgs.nixlore.dev>
In-Reply-To: <361206@nixpkgs.nixlore.dev>
References: <361206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361206#issuecomment-2521813630
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/362028

should have added a darwin rebuild but it did not. (the package is new for darwin as meta.platforms was previously just linux but I changed it to unix).

[edit] ofborg updated the labels but can still see the results of the GHA evaluation counts.
https://github.com/NixOS/nixpkgs/actions/runs/12178480057?pr=362028

but it should look like: https://github.com/paparodeo/nixpkgs/actions/runs/12194693847
