From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: make auto-refresh run (and work)
Date: Wed, 08 Nov 2023 19:46:17 +0000
Message-ID: <261993.c1802543924@nixpkgs.nixlore.dev>
In-Reply-To: <261993@nixpkgs.nixlore.dev>
References: <261993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261993#issuecomment-1802543924
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please take a look at the `fwupd-refresh.service` file. It runs with `DynamicUser = true;` so the `fwupd-refresh` only exists while the service is running. This is expected. Is there any way to increase debugging so `fwupdmgr` can tell us what it is that fails?
