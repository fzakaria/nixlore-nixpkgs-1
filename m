From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vet: fix compilation on darwin
Date: Sat, 04 Jan 2025 03:40:23 +0000
Message-ID: <370510.c2570033418@nixpkgs.nixlore.dev>
In-Reply-To: <370510@nixpkgs.nixlore.dev>
References: <370510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370510#issuecomment-2570033418
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a new problem here that I didn't realize because I just got a new darwin machine. This package's binaries have been failing at least since 24.05 on Darwin. [This](https://github.com/mozilla/cargo-vet/blob/3c3f1e0c01abfac346a4c63a7ecfa5004f769ec9/src/main.rs#L363) is what fails on Darwin. I'll work on sending a patch upstream soon-ish.
