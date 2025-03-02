From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: 0.138.0 -> 2.2.1
Date: Sun, 02 Mar 2025 20:08:24 +0000
Message-ID: <382472.c2692884717@nixpkgs.nixlore.dev>
In-Reply-To: <382472@nixpkgs.nixlore.dev>
References: <382472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382472#issuecomment-2692884717
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There could be some modernization, such as using `tag` instead of `rev` for `fetchFromGitHub`, and using the fixed-point arguments `(finalAttrs: { })` instead of `let pname = ...; version = ...; in buildRustPackage { inherit pname version; }`, but I think it's also okay to do them in separate PRs.

Do you prefer adding commits to address them, or merge as-is?
