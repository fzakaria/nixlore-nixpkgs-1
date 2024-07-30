From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Tue, 30 Jul 2024 14:41:10 +0000
Message-ID: <287852.c2258524866@nixpkgs.nixlore.dev>
In-Reply-To: <287852@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#issuecomment-2258524866
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It marks them both as unused, while they are use to construct the default parameter value in the following function definition.

See https://github.com/NixOS/nixpkgs/issues/331085 and similar discussion in https://github.com/NixOS/nixpkgs/pull/330589. TL.DR it may not work as you wish.
