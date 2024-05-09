From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: unbreak enableWebService
Date: Thu, 09 May 2024 16:53:33 +0000
Message-ID: <308824.c2103042520@nixpkgs.nixlore.dev>
In-Reply-To: <308824@nixpkgs.nixlore.dev>
References: <308824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308824#issuecomment-2103042520
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready for review. Tests look good. I'm not so concerned about JDK 8, as (as I said) it's still maintained and not really relevant for any security functions.

We can still look into packaging metro-jax-ws (for wsimport) or disabling the webservices and java support alltogether, but that is another discussion.
