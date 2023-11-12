From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK32: 3.2.3 -> 3.2.4
Date: Sun, 12 Nov 2023 15:16:51 +0000
Message-ID: <266945.c1807156247@nixpkgs.nixlore.dev>
In-Reply-To: <266945@nixpkgs.nixlore.dev>
References: <266945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266945#issuecomment-1807156247
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i opened this PR as a draft because we're in ZHF and this introduces failures
which i guess means my intent is to have this merged after the 23.11 branch-off (in 8 days)
unless all the breakages can be fixed and the changes reviewed before then

> What's the procedure here, do you want to add my changes to your PR or should they be their own?

i don't think there's a set procedure

if you were to open a separate PR i'd probably add your change to this PR and mark this one as closing yours
so a separate PR is probably only useful if you want to separate discussion of the tenacity/audacity failure from the slade and erlang-ls one
