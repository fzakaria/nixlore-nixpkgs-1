From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mwprocapture
Date: Tue, 03 Jun 2025 14:04:40 +0000
Message-ID: <403297.c2935417000@nixpkgs.nixlore.dev>
In-Reply-To: <403297@nixpkgs.nixlore.dev>
References: <403297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403297#issuecomment-2935417000
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> THANK YOU!

Proceed with caution, the current driver is not compatible with Linux 6.15, so you'll need to pin your kernel in your NixOS configuration to `linuxPackages_6_12`.
