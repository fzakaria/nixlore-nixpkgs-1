From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "spirv-llvm-translator: move spirv-tools to nativeBuildInputs"
Date: Fri, 03 Nov 2023 08:03:36 +0000
Message-ID: <265107.c1792014267@nixpkgs.nixlore.dev>
In-Reply-To: <265107@nixpkgs.nixlore.dev>
References: <265107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265107#issuecomment-1792014267
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild amount isn't that small.  Perhaps target `staging-next` instead?  (especially if it only happens after the llvm upgrade which isn't in master yet)
