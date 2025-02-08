From: "cadkin" <cadkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang++ --print-file-name does not find libc++.modules.json with libcxxStdenv which is used by Cmake to enable std module support
Date: Sat, 08 Feb 2025 21:25:26 +0000
Message-ID: <370217.c2645949046@nixpkgs.nixlore.dev>
In-Reply-To: <370217@nixpkgs.nixlore.dev>
References: <370217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370217#issuecomment-2645949046
X-GitHub-Login: cadkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another development on this: https://github.com/llvm/llvm-project/pull/122370

If I had to guess we'll need to do something similar except the path should refer to the store path for libcxx somehow... a bit more complicated than the above patch.
