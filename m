From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mint-l-icons
Date: Sat, 08 Feb 2025 13:41:06 +0000
Message-ID: <380201.c2645675324@nixpkgs.nixlore.dev>
In-Reply-To: <380201@nixpkgs.nixlore.dev>
References: <380201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380201#issuecomment-2645675324
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/370750 enforces no broken symlinks, I set `dontCheckForBrokenSymlinks` for now 5e69c8f295ca14ae11947531554e042bd5f9e802. And yes this is an upstream issue, if you have time please help with reporting.
