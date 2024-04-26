From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anchor: init at 0.29.0
Date: Fri, 26 Apr 2024 20:21:10 +0000
Message-ID: <302585.c2080066843@nixpkgs.nixlore.dev>
In-Reply-To: <302585@nixpkgs.nixlore.dev>
References: <302585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302585#issuecomment-2080066843
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xrelkd 
Do you have any example devshell on how to make anchor work? I presume this requires https://github.com/NixOS/nixpkgs/pull/304009 for cargo-build-sbf?

But even with #304009 applied, `nix-shell -p anchor solana-validator`

When I tried to run `anchor build` on some hello-world repo, I can see it's trying to 
`⠤ 🚚 Downloading https://github.com/solana-labs/platform-tools/releases/download`
Then failed with 
`[2024-04-26T19:02:55.287817230Z ERROR cargo_build_sbf] Failed to install platform-tools: Read-only file system (os error 30)`

Am I missing something here?

Best
