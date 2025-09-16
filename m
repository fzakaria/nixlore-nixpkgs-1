From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Tue, 16 Sep 2025 20:36:48 +0000
Message-ID: <364094.c3300276419@nixpkgs.nixlore.dev>
In-Reply-To: <364094@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#issuecomment-3300276419
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `sweethome3d.application` is broken in PR #443523.

`sweethome3d.application` has been broken on darwin for a while
Last successful build: https://hydra.nixos.org/build/293340097 (2025 March)
First failed build: https://hydra.nixos.org/build/294928846 (2025 April)

Ignoring the error message above, I'd have guessed the build failure was caused by https://github.com/NixOS/nixpkgs/pull/375212 changing the directory layout of zulu
(Also, the PR was merged between March and April).

I'll test if updating the path fixes anything.

Edit: I noticed the build failure I linked (in Hydra) in not the same as the one in your linked PR.

So I guess there might be two problems
