From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: declare darwin as badPlatform
Date: Mon, 20 Nov 2023 19:10:38 +0000
Message-ID: <268572.c1819649101@nixpkgs.nixlore.dev>
In-Reply-To: <268572@nixpkgs.nixlore.dev>
References: <268572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268572#issuecomment-1819649101
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is incorrect, the proper way seems to be setting `badPlatforms` in rpm to make it and it's dependants not show up on hydra https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-badPlatforms
