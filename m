From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] freeimage: unstable-2021-11-01 -> 3.18.0-unstable-2024-04-18
Date: Wed, 01 Jan 2025 13:16:56 +0000
Message-ID: <369766.c2567006412@nixpkgs.nixlore.dev>
In-Reply-To: <369766@nixpkgs.nixlore.dev>
References: <369766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369766#issuecomment-2567006412
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I observed reproducibility issues with `autoSignDarwinBinariesHook`, and the hook can be removed without issues on my setup. Any ideas why it is needed in the first place? The original PR adding this didn't provide much context: https://github.com/NixOS/nixpkgs/pull/195686/commits/fd0989d64cd779d287ec6c753a3f22ebfd617090
