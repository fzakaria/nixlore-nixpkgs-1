From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restinio: fix build
Date: Sun, 02 Feb 2025 18:09:55 +0000
Message-ID: <375955.c2629497971@nixpkgs.nixlore.dev>
In-Reply-To: <375955@nixpkgs.nixlore.dev>
References: <375955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375955#issuecomment-2629497971
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, seems like I forgot my own suggestion https://github.com/NixOS/nixpkgs/pull/368300#pullrequestreview-2530802889. `__darwinAllowLocalNetworking = true;` helps, but some tests still fail with not enough permissions, but the amount seems manageable.
