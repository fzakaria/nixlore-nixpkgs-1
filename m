From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Playwright 1.50.1
Date: Fri, 24 Jan 2025 09:10:10 +0000
Message-ID: <358638.c2612023319@nixpkgs.nixlore.dev>
In-Reply-To: <358638@nixpkgs.nixlore.dev>
References: <358638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358638#issuecomment-2612023319
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto @phaer I don't have KVM enabled linux machine so can't run nixos test, but `playwright test` works for me on macos and ubuntu. Fixed ld libraries for webkit on linux, it still fails trying to start wayland display, left TODO if someone wants to fix it.
