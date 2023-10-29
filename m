From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfconf: fix xfwm4 segfaults after update to 4.18.2
Date: Sun, 29 Oct 2023 23:26:56 +0000
Message-ID: <264230.c1784271024@nixpkgs.nixlore.dev>
In-Reply-To: <264230@nixpkgs.nixlore.dev>
References: <264230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264230#issuecomment-1784271024
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this is really my bad :bow: , since the crash actually is presented in the nixosTests.xfce, we really should fail the test in this case.

@ofborg test xfce
