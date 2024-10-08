From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 17.2.5 -> 17.2.8
Date: Tue, 08 Oct 2024 05:04:57 +0000
Message-ID: <346343.c2398846776@nixpkgs.nixlore.dev>
In-Reply-To: <346343@nixpkgs.nixlore.dev>
References: <346343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346343#issuecomment-2398846776
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Unfortunately yes, see https://github.com/NixOS/nixpkgs/issues/323011#issuecomment-2392982772

To the extent where, if this displays on Hydra and no one can find a fix, maybe it should not be a channel blocker (because it'll block the entire channel)

Edit: Or rather I should say; EITHER the test or gitlab itself is flaky. I have yet to personally reproduce it outside of the test, however (ie. never seen on our staging or prod environments.) But on the test, it's reproducible without this version bump.
