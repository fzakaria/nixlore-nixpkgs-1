From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.nautilus: Add meta.mainProgram
Date: Mon, 29 Jan 2024 20:23:18 +0000
Message-ID: <284832.c1915499235@nixpkgs.nixlore.dev>
In-Reply-To: <284832@nixpkgs.nixlore.dev>
References: <284832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284832#issuecomment-1915499235
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change is correct – the `.nautilus-wrapped` variant should never be called directly.

But please change the commit message to also be `gnome.nautilus: Add meta.mainProgram`.
