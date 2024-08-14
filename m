From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazarr: set systemd config KillSignal to SIGINT to fix timeout
Date: Wed, 14 Aug 2024 17:46:34 +0000
Message-ID: <334675.c2289456651@nixpkgs.nixlore.dev>
In-Reply-To: <334675@nixpkgs.nixlore.dev>
References: <334675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334675#issuecomment-2289456651
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, maybe we should update the test to avoid a regression on this. But I'm not familiar with NixOS tests (yet).

Is there a way to stop the service from the test and check that it does not hang?
