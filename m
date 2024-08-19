From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.systemd-boot.memtest86: only run when `memtest86plus` is available
Date: Mon, 19 Aug 2024 14:49:18 +0000
Message-ID: <335825.c2296766806@nixpkgs.nixlore.dev>
In-Reply-To: <335825@nixpkgs.nixlore.dev>
References: <335825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335825#issuecomment-2296766806
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 if this is now fine by you, we can squash & merge

I tested, and building the test on/for `aarch64-linux` is now a no-op
