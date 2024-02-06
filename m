From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Tue, 06 Feb 2024 08:24:05 +0000
Message-ID: <280501.c1929000306@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#issuecomment-1929000306
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 greetings !

first, thank you for working on this. you have clearly put fair bit of work into this! Good stuff

initial impression is, that this approach is at least not very intrusive ( eg easy to change )

my first question would be, can we avoid `hardcodeZeroVersion = true` for repositories that clearly don't have any tags ?
