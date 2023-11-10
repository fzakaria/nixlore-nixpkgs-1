From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 10 Nov 2023 16:33:47 +0000
Message-ID: <263048.c1806052187@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#issuecomment-1806052187
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a patch that I haven't tested at all.
This isn't the ROCm fork so theoretically aarch64 with AMDGPU should work just fine, but I don't know.
Too sick to go too in-depth with this right now.
[openai-triton-llvm.patch.txt](https://github.com/NixOS/nixpkgs/files/13321433/openai-triton-llvm.patch.txt)
