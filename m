From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Mon, 10 Jun 2024 17:16:43 +0000
Message-ID: <317900.c2158904255@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#issuecomment-2158904255
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a Mac with Nix to test on, but some googling indicates that OS X may kill processes with improper code signing--it sounds like you might see something like `EXC_BAD_ACCESS (SIGKILL (Code Signature Invalid))`.

To debug further maybe you want to use something like `dtruss`. Maybe you can also try turning off "System Integrity Protection"?
