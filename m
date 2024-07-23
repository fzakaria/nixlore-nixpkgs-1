From: "kbdharun" <kbdharun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 2.4.2 -> 2.4.3
Date: Tue, 23 Jul 2024 17:42:28 +0000
Message-ID: <329286.r2194641793@nixpkgs.nixlore.dev>
In-Reply-To: <329286@nixpkgs.nixlore.dev>
References: <329286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329286#pullrequestreview-2194641793
X-GitHub-Login: kbdharun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in https://github.com/Vanilla-OS/apx/issues/381#issuecomment-2245758076, the ldflags at line 26 should be modified to set version too (it can use the version defined above directly if possible).
