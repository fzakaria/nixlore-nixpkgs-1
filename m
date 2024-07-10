From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: combine `out` and `lib` outputs on Darwin
Date: Wed, 10 Jul 2024 18:41:48 +0000
Message-ID: <325525.c2221195090@nixpkgs.nixlore.dev>
In-Reply-To: <325525@nixpkgs.nixlore.dev>
References: <325525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325525#issuecomment-2221195090
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried patching LLVM, but it caused a cycle between `out` and `lib`.
