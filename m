From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Fri, 22 Nov 2024 15:16:50 +0000
Message-ID: <356622.c2493992082@nixpkgs.nixlore.dev>
In-Reply-To: <356622@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#issuecomment-2493992082
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nit: can you configure your editor to use 2 space indentation in nixpkgs? There are tabs in `configurePhase` and likely that's why you didn't spot the formatting issue.

interesting, the code before the review was nixfmt-rfc-style complaint, and my local configuration do use 2 space width; but the last change commited directly from the suggestions [9eba09](https://github.com/NixOS/nixpkgs/pull/356622/commits/9eba0998f0a9199ee235443a95f312d9a44b7877) was the one.

my fault was not rebasing to the very last commit that do introduce the changes, I was under the impression that [cc4d769](https://github.com/NixOS/nixpkgs/pull/356622/commits/cc4d7695e85e9b5f284f8b253ea80bfbed973e8c) broke it, but it was [9eba09](https://github.com/NixOS/nixpkgs/pull/356622/commits/9eba0998f0a9199ee235443a95f312d9a44b7877). Rebasing with the github changes do identify the issue using ```--check```.
