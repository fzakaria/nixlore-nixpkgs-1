From: "juliuskreutz" <juliuskreutz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Fri, 27 Dec 2024 19:26:03 +0000
Message-ID: <364133.c2563971549@nixpkgs.nixlore.dev>
In-Reply-To: <364133@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#issuecomment-2563971549
X-GitHub-Login: juliuskreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Almost. You are still using Nix interpolation in the derivation script. Just removing the braces would solve. Basically all the mkDerivation arguments are passed in as bash variables.

I have tried that but it didn't work. I wouldn't be able to tell you the reason though.

Is interpolating bad practice?
