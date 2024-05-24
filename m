From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Common pattern of `.${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}")` should be encapsulated in library function
Date: Fri, 24 May 2024 09:30:14 +0000
Message-ID: <314224.c2129068572@nixpkgs.nixlore.dev>
In-Reply-To: <314224@nixpkgs.nixlore.dev>
References: <314224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314224#issuecomment-2129068572
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps this could be something that is handled by `mkDerivation`?

You are right, maybe we should have a unified pattern like `srcForSystem`.
