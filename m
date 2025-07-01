From: "pcc" <pcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang: embed resource directory in Clang libraries
Date: Tue, 01 Jul 2025 04:14:26 +0000
Message-ID: <420382.c3021688220@nixpkgs.nixlore.dev>
In-Reply-To: <420382@nixpkgs.nixlore.dev>
References: <420382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420382#issuecomment-3021688220
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream patch landed, ready for review.

I noticed one more issue with absolute resource directory paths and sent a fix: llvm/llvm-project#146449

I wouldn't expect landing this PR to regress anything in the meantime though because resource directory lookup via the API doesn't work anyway.
