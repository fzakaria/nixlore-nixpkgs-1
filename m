From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: declare darwin as badPlatform
Date: Tue, 21 Nov 2023 07:45:30 +0000
Message-ID: <268572.c1820390996@nixpkgs.nixlore.dev>
In-Reply-To: <268572@nixpkgs.nixlore.dev>
References: <268572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268572#issuecomment-1820390996
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is incorrect, the proper way seems to be setting `badPlatforms` in rpm to make it and it's dependants not show up on hydra https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-badPlatforms

Thanks @Artturin, this looks like the thing I want to do. Do I also need to add darwin back under `platforms` when setting `badPlatforms = platforms.darwin;` ?
