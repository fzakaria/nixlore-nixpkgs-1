From: "john-rodewald" <john-rodewald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gex: fix Darwin build
Date: Mon, 26 May 2025 05:46:16 +0000
Message-ID: <410749.c2908604038@nixpkgs.nixlore.dev>
In-Reply-To: <410749@nixpkgs.nixlore.dev>
References: <410749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410749#issuecomment-2908604038
X-GitHub-Login: john-rodewald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rust sys crates often vendor C source code and compile on demand if the system dependency can't be found.

I just built and ran this successfully (without including zlib) on x86_64-linux (NixOS). I think we should be fine with a platform check. I extended the branch.
