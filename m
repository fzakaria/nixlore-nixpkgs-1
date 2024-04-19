From: "sequencer" <sequencer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.72.0 -> 1.73.0
Date: Fri, 19 Apr 2024 16:08:36 +0000
Message-ID: <305176.c2066878974@nixpkgs.nixlore.dev>
In-Reply-To: <305176@nixpkgs.nixlore.dev>
References: <305176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305176#issuecomment-2066878974
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM test failed:
https://logs.ofborg.org/?key=nixos/nixpkgs.305176&attempt_id=7746b96f-d83f-4658-a57c-2c3954e9c345

Has been fixed in:
llvm/llvm-project#89318

It doesn't affect circt function, thus safe to waive this issue.
It is included in the next version of circt.
