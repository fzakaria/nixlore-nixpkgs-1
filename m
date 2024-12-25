From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages{12-git}.clang: don't swallow unsupported option errors when compiling + linking
Date: Wed, 25 Dec 2024 21:09:44 +0000
Message-ID: <356547.c2562000485@nixpkgs.nixlore.dev>
In-Reply-To: <356547@nixpkgs.nixlore.dev>
References: <356547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356547#issuecomment-2562000485
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next LLVM bump will drop the patch. Also, we probably should be using `getVersionFile` in the event something conflicts.
