From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: fix cross-compile with python
Date: Thu, 23 Jan 2025 04:49:15 +0000
Message-ID: <275731.c2608849905@nixpkgs.nixlore.dev>
In-Reply-To: <275731@nixpkgs.nixlore.dev>
References: <275731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275731#issuecomment-2608849905
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. Removed previous approach. Right now I created patch `gdb/python/python-config.py`.
I will try upstream it to gdb.  Same "patch" approach I'm trying now upstream to LLDB https://github.com/llvm/llvm-project/pull/123735
