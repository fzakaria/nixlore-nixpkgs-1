From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Mon, 12 May 2025 05:03:17 +0000
Message-ID: <406283.c2870845612@nixpkgs.nixlore.dev>
In-Reply-To: <406283@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283#issuecomment-2870845612
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon The dependency on typing-extensions got introduced [here](https://github.com/Rogdham/pyzstd/commit/17468689cf3581027f9b03581cdd58f85633f351). It seems like the only usage is `@deprecated`.
