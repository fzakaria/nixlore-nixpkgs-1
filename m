From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amazon-image: Support UEFI boot on x86
Date: Sun, 13 Oct 2024 18:33:32 +0000
Message-ID: <343939.c2409079800@nixpkgs.nixlore.dev>
In-Reply-To: <343939@nixpkgs.nixlore.dev>
References: <343939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343939#issuecomment-2409079800
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. Tested booting this on `t2.medium` (legacy BIOS only) and `t3a.medum` (UEFI)` and both worked!

Seems the version check didn't work but that was fixed by rebasing onto master which includes

https://github.com/NixOS/nixpkgs/pull/340501
