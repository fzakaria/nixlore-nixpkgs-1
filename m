From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: 20240611 -> 20250512
Date: Wed, 28 May 2025 11:07:25 +0000
Message-ID: <409442.r2874581735@nixpkgs.nixlore.dev>
In-Reply-To: <409442@nixpkgs.nixlore.dev>
References: <409442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409442#pullrequestreview-2874581735
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> When trying to run the binaries, I come across sh: line 1: xmessage: command not found error.

I got the same error when I didn't have jack enabled. so I did `jack.enable = true;` and they all work.
the error message also includes that jack server is not running so no need for a fix.

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
