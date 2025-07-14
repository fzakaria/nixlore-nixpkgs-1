From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tome4: add ``Wno-error``s to fix compilation
Date: Mon, 14 Jul 2025 11:54:17 +0000
Message-ID: <369773.c3069204322@nixpkgs.nixlore.dev>
In-Reply-To: <369773@nixpkgs.nixlore.dev>
References: <369773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369773#issuecomment-3069204322
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It currently also fails because libX11 is missing as dependency. Not sure why it wasn't an issue before.
