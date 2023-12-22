From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] wamr: 1.2.3 -> 1.3.0
Date: Fri, 22 Dec 2023 15:13:44 +0000
Message-ID: <274072.c1867799638@nixpkgs.nixlore.dev>
In-Reply-To: <274072@nixpkgs.nixlore.dev>
References: <274072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274072#issuecomment-1867799638
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there something I am missing? :)

Not really. I think you are right in general about the breaking changes notice. However, we are only providing the `iwasm` executable in our derivation and the only change relative to it `guest::host` when mapping files and directories, which is the expected behavior on other WebAssembly CLI runtimes (e.g. `wasmtime` or `wasmedge`).

However I understand that we should not backport if acting by the book. I have no strong reasons to backport either at this time other than "keep the latest release on release-23.11", so I'm good closing this PR.
