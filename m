From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: also apply GOTOffsetMap to versions 15 and 16
Date: Mon, 03 Mar 2025 07:35:44 +0000
Message-ID: <384367.r2653275996@nixpkgs.nixlore.dev>
In-Reply-To: <384367@nixpkgs.nixlore.dev>
References: <384367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384367#pullrequestreview-2653275996
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just noticed that this patch is also applied for llvm14 via `https://github.com/llvm/llvm-project/commit/2e1b838a889f9793d4bcd5dbfe10db9796b77143.patch` so could just also update those conditions to apply to llvm 15 & 16 too.
