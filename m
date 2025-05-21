From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: use system jemalloc
Date: Wed, 21 May 2025 00:14:52 +0000
Message-ID: <409024.c2896109872@nixpkgs.nixlore.dev>
In-Reply-To: <409024@nixpkgs.nixlore.dev>
References: <409024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409024#issuecomment-2896109872
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you add a nixos test for this behavior?

As the NixOS Tests run with a 4k pagesize kernel, I don't think it is possible to test the behavior within a NixOS test.
