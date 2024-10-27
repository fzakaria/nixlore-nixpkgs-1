From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] teams-for-linux: 1.9.5 -> 1.11.2; electron 30 -> 32
Date: Sun, 27 Oct 2024 18:01:12 +0000
Message-ID: <351714.c2440119122@nixpkgs.nixlore.dev>
In-Reply-To: <351714@nixpkgs.nixlore.dev>
References: <351714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351714#issuecomment-2440119122
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulling out the versionCheckProgramArg commit, we don't have the concept of versionCheckHook in 24.05
