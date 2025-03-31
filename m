From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 20:11:25 +0000
Message-ID: <393359.c2767289529@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2767289529
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya I hear you, but this would mean supporting 2 build systems for a year (stable in Nixpkgs vs master). That's a huge nightmare --- I'm scared from so many other projects being in "two build system mode" definitively (e,g, GHC, @ElvishJerricco knows about that). It's a horrible place to be for upstream and downstream alike.

I am planning on spending  bunch of time working really hard on fixing all the downstream packages that need to be bumped. Let me make clear, whatever pain this bumps causes this month should be *my problem*, not *your problems*. Yes, I'll have to do some extra work, but that extra work will be confined to April, not spread out until November. That is easily worth it to me.
