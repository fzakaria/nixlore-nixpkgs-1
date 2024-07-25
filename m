From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.linux
Date: Thu, 25 Jul 2024 23:10:40 +0000
Message-ID: <321667.c2251548601@nixpkgs.nixlore.dev>
In-Reply-To: <321667@nixpkgs.nixlore.dev>
References: <321667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321667#issuecomment-2251548601
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this thread which seems to be related: https://www.linuxquestions.org/questions/slackware-14/error-building-kernel-6-1-44-on-current-with-clang-4175727865/

Looks like we'll have to get this patch in: https://lore.kernel.org/lkml/20230809-gds-v1-1-eaac90b0cbcc@google.com/
