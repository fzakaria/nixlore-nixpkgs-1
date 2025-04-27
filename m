From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vrcx: Build from source
Date: Sun, 27 Apr 2025 22:09:47 +0000
Message-ID: <402174.c2833662803@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174#issuecomment-2833662803
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, we should probably add `--no-install` and `--ozone-platform-hint=auto` to launch args so vrcx doesnt need to relaunch and add that param itself but thats a minor thing.

I don't believe --no-install is required because it only installs if `$APPIMAGE` is defined. I'll add `--ozone-platform-hint=auto`.
