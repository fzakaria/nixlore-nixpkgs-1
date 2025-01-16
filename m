From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmwareTools: 2.10.0 -> 2.12.0
Date: Thu, 16 Jan 2025 08:09:53 +0000
Message-ID: <373685.c2594781588@nixpkgs.nixlore.dev>
In-Reply-To: <373685@nixpkgs.nixlore.dev>
References: <373685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373685#issuecomment-2594781588
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tried building your patch on `nixos-24.11` and `nixos-24.05` assuming the recent GCC-14 bump might have something to do with it, but no; they all fail with the same error message. It's definitely an issue introduced by [this commit](https://github.com/ARM-software/arm-trusted-firmware/commit/ffb7742125def3e0acca4c7e4d3215af5ce25a31).
