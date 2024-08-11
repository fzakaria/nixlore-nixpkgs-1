From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `ibt` hardening flag on aarch64 & x86_64
Date: Sun, 11 Aug 2024 17:14:14 +0000
Message-ID: <333895.c2282828466@nixpkgs.nixlore.dev>
In-Reply-To: <333895@nixpkgs.nixlore.dev>
References: <333895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333895#issuecomment-2282828466
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In digging up details for the manual entry, I'm reminded that linux currently lacks _userspace_ support for x86_64's IBT. So for now at least that's completely untestable.
