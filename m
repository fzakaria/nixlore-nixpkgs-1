From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: rewrite assert statements with debug info
Date: Wed, 02 Oct 2024 16:16:32 +0000
Message-ID: <345948.c2389077930@nixpkgs.nixlore.dev>
In-Reply-To: <345948@nixpkgs.nixlore.dev>
References: <345948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345948#issuecomment-2389077930
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we integrate more of pytest then? Does our framework have to be as custom as it is?

The idea is a pretty neat one, as the machines map intuitively to pytest fixtures. 
But we run into the issues of (1) whether the test order should be deterministic or if the machines should be reset between each test, and (2) the fact that pytest loves swallowing stdout and stderr.
