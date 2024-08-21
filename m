From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2024 upgrades
Date: Wed, 21 Aug 2024 22:19:59 +0000
Message-ID: <335969.c2303117356@nixpkgs.nixlore.dev>
In-Reply-To: <335969@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969#issuecomment-2303117356
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 packages failed to build:

>    ryujinx

This is an ongoing problem: #325857

>    tests.writers.simple.fsharp

This is also broken in master, but I'm not 100% sure why `nixpkgs-review` started building it.
