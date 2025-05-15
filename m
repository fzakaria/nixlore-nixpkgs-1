From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcget: use cargo-tauri.hook
Date: Thu, 15 May 2025 13:08:31 +0000
Message-ID: <407144.c2883755783@nixpkgs.nixlore.dev>
In-Reply-To: <407144@nixpkgs.nixlore.dev>
References: <407144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407144#issuecomment-2883755783
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a commit that addresses @Scrumplex's review.
It also contains changes to buildInputs: I removed `dbus` and `gtk3` (not sure why `dbus` was needed, and `gtk3` is propagated anyways) and moved `openssl` to the linux-only deps (it's not needed on darwin).
