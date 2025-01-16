From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmwareTools: 2.10.0 -> 2.12.0
Date: Thu, 16 Jan 2025 05:22:43 +0000
Message-ID: <373685.c2594561513@nixpkgs.nixlore.dev>
In-Reply-To: <373685@nixpkgs.nixlore.dev>
References: <373685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373685#issuecomment-2594561513
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please redact the previous comment. `git-blame` shows me this is the offending commit: https://github.com/ARM-software/arm-trusted-firmware/commit/ffb7742125def3e0acca4c7e4d3215af5ce25a31. Given that I'm not familiar with this codebase, I am not aware of what an actual fix (which should be sent upstream) would look like.
