From: "Builditluc" <Builditluc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youki: 0.3.2 -> 0.3.3
Date: Sat, 10 Aug 2024 16:01:41 +0000
Message-ID: <333649.c2282194582@nixpkgs.nixlore.dev>
In-Reply-To: <333649@nixpkgs.nixlore.dev>
References: <333649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333649#issuecomment-2282194582
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird, yeah... I don't know what's up and unfortunately cannot test it (don't have an aarch64-linux machine).

The [logs](https://logs.ofborg.org/?key=nixos/nixpkgs.333649&attempt_id=e8c8e75d-a82f-4cf7-8a31-844fcf200696) don't seem to contain useful information except for the message that a timeout occurred.

EDIT: Let's wait for the result of aarch64-darwin to see if it's an issue with aarch64 in general or just with aarch64-linux
