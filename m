From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] ninja: 1.11.1 -> 1.12.1
Date: Mon, 22 Apr 2024 07:26:15 +0000
Message-ID: <303416.c2068673148@nixpkgs.nixlore.dev>
In-Reply-To: <303416@nixpkgs.nixlore.dev>
References: <303416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303416#issuecomment-2068673148
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is I see no such errors, when I run `nix build .#meson` it just proceeds to download deps and starts building then fails at coreutils checkphase, not at meson patchphase. Tested from this branch `ninja`.
