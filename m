From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] KDE Gear 24.08.2
Date: Thu, 10 Oct 2024 17:40:35 +0000
Message-ID: <347756.c2405696830@nixpkgs.nixlore.dev>
In-Reply-To: <347756@nixpkgs.nixlore.dev>
References: <347756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347756#issuecomment-2405696830
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cutter` and `falkon` use internal PySide APIs, `openusd` depends on PyQt6 which is still broken on 6.8 and will likely remain so for a while.
