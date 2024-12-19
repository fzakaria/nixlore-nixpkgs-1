From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx on RISC-V (requires Java, but why?)
Date: Thu, 19 Dec 2024 14:16:06 +0000
Message-ID: <366533.c2554238046@nixpkgs.nixlore.dev>
In-Reply-To: <366533@nixpkgs.nixlore.dev>
References: <366533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366533#issuecomment-2554238046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is in a test only dependency. Please submit a PR to make it conditional. I myself won't invest any time in riscv support.
