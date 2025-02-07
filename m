From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Fri, 07 Feb 2025 21:40:51 +0000
Message-ID: <380196.c2644180361@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2644180361
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `llvm_20` is also affected, this part looks relevant:
https://github.com/llvm/llvm-project/blob/622df0ee9226b90e924538909337d55333d5d2fa/lldb/bindings/python/CMakeLists.txt#L151-L155
