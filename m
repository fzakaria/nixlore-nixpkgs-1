From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/build: init
Date: Tue, 31 Dec 2024 12:40:31 +0000
Message-ID: <368690.c2566417192@nixpkgs.nixlore.dev>
In-Reply-To: <368690@nixpkgs.nixlore.dev>
References: <368690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368690#issuecomment-2566417192
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should do this, because builds of attributes can be _very_ resource-intensive, which is why we said that only evaluation should be done by GHA in https://discourse.nixos.org/t/equinix-metal-cta-infra-short-update/56538
