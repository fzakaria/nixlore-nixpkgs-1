From: "PaulDance" <PaulDance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_slint-lsp_1.5.1_=E2=86=92_1.8.0?=
Date: Fri, 25 Oct 2024 09:36:51 +0000
Message-ID: <350459.c2437337942@nixpkgs.nixlore.dev>
In-Reply-To: <350459@nixpkgs.nixlore.dev>
References: <350459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350459#issuecomment-2437337942
X-GitHub-Login: PaulDance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response!

> Not sure why @r-ryantm didn't updated it automatically

The build it automatically attempted at each update [previously failed](https://nixpkgs-update-logs.nix-community.org/slint-lsp/2024-10-14.log).

> but see #351029

The `doCheck = false;` you added there is probably what should fix it, if I understand things correctly.
