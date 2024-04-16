From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: fix shell completions
Date: Tue, 16 Apr 2024 22:01:12 +0000
Message-ID: <303871.c2059988665@nixpkgs.nixlore.dev>
In-Reply-To: <303871@nixpkgs.nixlore.dev>
References: <303871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303871#issuecomment-2059988665
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @drupol for the review, that failure does not look related to my change, I don't think `moto` and `pdm` depend on each other in any way, could that be a dependency of the CI? I have rebased on `master`, let's see if that fixes it

https://logs.ofborg.org/?key=nixos/nixpkgs.303871&attempt_id=91327838-f177-4517-b19f-d6a53ad21897

Edit: These tests were already failing on #300953 for the same reason
