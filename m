From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.terminal-emulators: Fix lomiri-terminal-app test after mesa change
Date: Fri, 13 Sep 2024 19:04:32 +0000
Message-ID: <341573.c2349947554@nixpkgs.nixlore.dev>
In-Reply-To: <341573@nixpkgs.nixlore.dev>
References: <341573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341573#issuecomment-2349947554
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, and it seems like the colour is *not* broken under aarch64 icewm software rendering? Let's just disable the colour test then…
