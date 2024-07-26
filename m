From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: fix quotes in config path
Date: Fri, 26 Jul 2024 17:26:22 +0000
Message-ID: <319188.c2253182339@nixpkgs.nixlore.dev>
In-Reply-To: <319188@nixpkgs.nixlore.dev>
References: <319188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319188#issuecomment-2253182339
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, I'm not sure, is finalConfig in line 97~98 also incorrect?

Looks ok to me: it's not being quoted again.
