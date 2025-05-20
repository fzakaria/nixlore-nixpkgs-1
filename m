From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptpad: missing coreutils
Date: Tue, 20 May 2025 11:27:21 +0000
Message-ID: <408753.c2893992692@nixpkgs.nixlore.dev>
In-Reply-To: <408753@nixpkgs.nixlore.dev>
References: <408753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408753#issuecomment-2893992692
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  common/onlyoffice/dist/x2t/x2t.js is missing in 2024.9, but it looks like it's here in 2024.12, so we probably ought to update the package in stable... Either way I think this particular error will work if you upgrade, let me know how it goes.

So this was actually fixed in d667d349bb5ef891133f6d7b2bc986abfff687c0 - not in the upgrade.

I've opened https://github.com/NixOS/nixpkgs/pull/409037 to fix this in stable, so you shouldn't need to mess with nixpkgs-unstable if you want to go back to that after a while
(might want to also backport https://github.com/NixOS/nixpkgs/pull/365514 but I don't think that one fixes any noticeable problem, and I don't know how to properly "chain" backport PRs, so, meh, good enough)

Thanks for bringing this up!
