From: "thesamesam" <thesamesam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.triton
Date: Tue, 28 Jan 2025 05:38:01 +0000
Message-ID: <369284.c2617935028@nixpkgs.nixlore.dev>
In-Reply-To: <369284@nixpkgs.nixlore.dev>
References: <369284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369284#issuecomment-2617935028
X-GitHub-Login: thesamesam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was likely the same as https://github.com/llvm/llvm-project/issues/124410 which ended up being a GCC bug which I've reported at https://gcc.gnu.org/PR118673.
