From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix darwin build
Date: Sun, 06 Oct 2024 00:05:51 +0000
Message-ID: <346727.c2395232191@nixpkgs.nixlore.dev>
In-Reply-To: <346727@nixpkgs.nixlore.dev>
References: <346727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346727#issuecomment-2395232191
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vscodium is not on 1.94 yet, so I guess we will have to either do this conditionally using e.g. `lib.versionAtLeast` or update vscodium too.

https://logs.ofborg.org/?key=nixos/nixpkgs.346727&attempt_id=41b20ee8-93ca-4c95-a31d-19b906a574fb
