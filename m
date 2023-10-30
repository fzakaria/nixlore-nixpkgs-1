From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.xfce: Check if any coredumps are found
Date: Mon, 30 Oct 2023 14:16:34 +0000
Message-ID: <264260.c1785314725@nixpkgs.nixlore.dev>
In-Reply-To: <264260@nixpkgs.nixlore.dev>
References: <264260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264260#issuecomment-1785314725
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grepped `No coredumps found` in previous [aarch64 test runs](https://logs.ofborg.org/?key=nixos/nixpkgs.264260&attempt_id=f86ff66a-f2c1-4bc5-927f-64b085edfd16) since it looks like we are running into No space left on device :joy: .
