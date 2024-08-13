From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `openssh_hnpWithKerberos` is broken after 9.8p1 upgrade
Date: Tue, 13 Aug 2024 13:19:50 +0000
Message-ID: <334154.c2286237753@nixpkgs.nixlore.dev>
In-Reply-To: <334154@nixpkgs.nixlore.dev>
References: <334154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334154#issuecomment-2286237753
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `#include "channels.h"` to `sshd.c` fixes the issue for me, I'm now trying to figure out why it only shows up on darwin-aarch64.
