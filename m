From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numbat: init at 1.6.3
Date: Tue, 31 Oct 2023 21:02:57 +0000
Message-ID: <264241.c1788031567@nixpkgs.nixlore.dev>
In-Reply-To: <264241@nixpkgs.nixlore.dev>
References: <264241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264241#issuecomment-1788031567
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just the aarch64-darwin (read: ARM-based Apple mac, M1/M2 chip) builder left. We don't really have a lot of machines which can run these tests, so they usually take a really long time (if they even complete at all). The fact that the tests run fine on x86_64 darwin, x86_64 linux and aarch64-linux is a good sign, and since it's not a very platform specific package, it will *probably* work on aarch64-darwin
