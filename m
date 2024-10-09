From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vimPlugins: add nvimRequireChecks
Date: Wed, 09 Oct 2024 13:08:47 +0000
Message-ID: <347398.c2402297919@nixpkgs.nixlore.dev>
In-Reply-To: <347398@nixpkgs.nixlore.dev>
References: <347398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347398#issuecomment-2402297919
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dbee failure looks like to be a duckdb rebuild failure. It's got a long test run so might just be transient issue with large rebuilds. Running the aarch64-linux build again. 

EDIT: lol 1 out of 3273 tests fail after a super long build... checking hydra history. 
Looks to be happening on hydra https://hydra.nixos.org/eval/1809285?filter=duckdb&compare=1809240&full=#tabs-still-fail
