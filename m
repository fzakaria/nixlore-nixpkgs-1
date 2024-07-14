From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_teams-for-linux_1.4.27_=E2=86=92_1.7.4?=
Date: Sun, 14 Jul 2024 21:19:21 +0000
Message-ID: <322636.c2227485857@nixpkgs.nixlore.dev>
In-Reply-To: <322636@nixpkgs.nixlore.dev>
References: <322636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322636#issuecomment-2227485857
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Julien76 How do you package teams-for-linux 1.7.4?

The upstream moves back to NPM `package-lock.json` in IsmaelMartinez/teams-for-linux#1284 and in release 1.6.0, meaning we need to rewrite this package's Nix expression.
