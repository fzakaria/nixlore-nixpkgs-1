From: "mitya57" <mitya57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpostal: Use real 1.1 release, add data files and enable tests
Date: Sun, 08 Dec 2024 16:09:11 +0000
Message-ID: <362841.c2526201090@nixpkgs.nixlore.dev>
In-Reply-To: <362841@nixpkgs.nixlore.dev>
References: <362841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362841#issuecomment-2526201090
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 Thank you for the hint! I added `withData` option now, similar to how it was done in #240179.
