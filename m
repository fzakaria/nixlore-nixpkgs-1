From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Mon, 22 Jul 2024 08:29:28 +0000
Message-ID: <327653.r2190958270@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#pullrequestreview-2190958270
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried building a minimal armv6l NixOS image for Raspberry Pi 1 including your NodeJS fixes and failed producing a working image. Since I'm busy for the next 2 weeks, I don't think I'll have the time to finish testing on armv6l soon.

But I think working NodeJS under Qemu is already a huge improvement compared to the current situation on master. Won't block - ACK from my side.

Reviewed-by: jue89 <jue89@users.noreply.github.com>
