From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pizauth: fix build on darwin
Date: Mon, 04 Nov 2024 02:42:33 +0000
Message-ID: <353410.c2453732003@nixpkgs.nixlore.dev>
In-Reply-To: <353410@nixpkgs.nixlore.dev>
References: <353410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353410#issuecomment-2453732003
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofalvai Is this cross-compilation or native compilation? 

Have no idea why aarch64 succeeded but x86_64 failed. Maybe it will be helpful to switch to the latest apple-sdk version?
