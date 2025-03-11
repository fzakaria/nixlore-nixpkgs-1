From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcomix: init at 3.11.0
Date: Tue, 11 Mar 2025 02:29:44 +0000
Message-ID: <361354.c2712343536@nixpkgs.nixlore.dev>
In-Reply-To: <361354@nixpkgs.nixlore.dev>
References: <361354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361354#issuecomment-2712343536
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that is unfortunate, since scrappy is now at 2.12.0 on nixpkgs, it breaks here is some comment from the latest changelog:
> Lock version of scrapy to 2.11.2 for the time being, as the upgrade to 2.12.0 breaks compatibility with the latest version of scrapy_splash

when upstream releases a version compatible with 2.12.0 and above, I'll update the PR.
