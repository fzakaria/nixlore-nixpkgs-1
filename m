From: "esp0xdeadbeef" <esp0xdeadbeef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: unpriv containers fail to start on 25.05 with "Failed to preserve net namespace"
Date: Thu, 05 Jun 2025 20:07:27 +0000
Message-ID: <414057.c2946001524@nixpkgs.nixlore.dev>
In-Reply-To: <414057@nixpkgs.nixlore.dev>
References: <414057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414057#issuecomment-2946001524
X-GitHub-Login: esp0xdeadbeef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It never built correctly on 25.05, at least if I'm interpreting the [Hydra logs for 25.05 LXC tests](https://hydra.nixos.org/job/nixos/release-25.05/nixos.tests.lxc.x86_64-linux/all) correctly.
The commit you're referencing is newer than this bug.

Just to be clear - I'm not a developer, just an LXC-unprivileged user.

EDIT: 
You might be right - it looks like trunk (unstable) started building successfully about a week ago.
