From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: init @ 2.1.0
Date: Mon, 10 Jun 2024 14:02:27 +0000
Message-ID: <318594.c2158463572@nixpkgs.nixlore.dev>
In-Reply-To: <318594@nixpkgs.nixlore.dev>
References: <318594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318594#issuecomment-2158463572
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In anticipation of migrating the `bisq-desktop` package to by-name, I named the attribute for Bisq 2 `bisq_2`, allowing me to use the attribute `bisq_1` for the current `bisq-desktop`.

However, the Bisq 2 executable is named `bisq2`. Therefore, I added the `mainProgram`  attribute so that `nix run` works.
