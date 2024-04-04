From: "jeslinmx" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cozette: add .psf
Date: Thu, 04 Apr 2024 07:06:02 +0000
Message-ID: <301440.c2036353432@nixpkgs.nixlore.dev>
In-Reply-To: <301440@nixpkgs.nixlore.dev>
References: <301440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301440#issuecomment-2036353432
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some experimenting, it seems that the provided `.psf` doesn't work with the virtual console (cf. https://github.com/slavfox/Cozette/issues/122). Maybe the way forward would be to run `bdf2psf` or `fnt2psf`, I'll work on that in a bit.
