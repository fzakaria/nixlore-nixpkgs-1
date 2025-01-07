From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: skip failing tests
Date: Tue, 07 Jan 2025 18:41:29 +0000
Message-ID: <371743.r2535118492@nixpkgs.nixlore.dev>
In-Reply-To: <371743@nixpkgs.nixlore.dev>
References: <371743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371743#pullrequestreview-2535118492
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ugh, I just spent ages debugging this myself only to stumble on your PR being referenced from an upstream issue :sweat_smile:

The changes look good and fix the build on my machine.

Could you mark this as fixing #366359 ?

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
