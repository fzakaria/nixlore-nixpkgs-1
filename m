From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: 1.0.0.238 -> 1.0.0.241
Date: Sat, 22 Jun 2024 09:05:13 +0000
Message-ID: <309435.c2183953517@nixpkgs.nixlore.dev>
In-Reply-To: <309435@nixpkgs.nixlore.dev>
References: <309435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309435#issuecomment-2183953517
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pokon548  emm, I found there are ready-made license packages in the archlinux community. 
https://aur.archlinux.org/packages/wechat-uos

Maybe we should remove `requireFile` with plain file from it ?

If that's feasible, I can submit a change later. by the ways, there should have some kinds of document to tell user how to get this file rather than just provide a kind of mainpage of whole operating system.
