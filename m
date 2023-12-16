From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.podman
Date: Sat, 16 Dec 2023 09:11:03 +0000
Message-ID: <274655.c1858769369@nixpkgs.nixlore.dev>
In-Reply-To: <274655@nixpkgs.nixlore.dev>
References: <274655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274655#issuecomment-1858769369
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisected to
```
5cb7e6505c881f10ac36e17cf7f6e0366392b4e8 is the first bad commit
commit 5cb7e6505c881f10ac36e17cf7f6e0366392b4e8
Author: R. Ryantm <ryantm-bot@ryantm.com>
Date:   Fri Dec 15 06:32:06 2023 +0000

    conmon: 2.1.8 -> 2.1.9

 pkgs/applications/virtualization/conmon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

```
