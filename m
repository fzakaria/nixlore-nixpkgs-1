From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-wallet-core: correct broken condition
Date: Fri, 16 May 2025 07:19:43 +0000
Message-ID: <407498.c2885867242@nixpkgs.nixlore.dev>
In-Reply-To: <407498@nixpkgs.nixlore.dev>
References: <407498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407498#issuecomment-2885867242
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The previous condition lines up with the configurePlatforms definition. (Which directly influences the --build / --host flags)

Okay, that is probably wrong too. See https://github.com/NixOS/nixpkgs/issues/278001 and https://github.com/NixOS/nixpkgs/pull/380005.

You can just put it here as we have to solve much more than this, and it doesn't help here in the short term.
