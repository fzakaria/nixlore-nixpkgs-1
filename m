From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Undocumented setup hooks
Date: Sat, 14 Sep 2024 13:43:27 +0000
Message-ID: <341479.c2350996522@nixpkgs.nixlore.dev>
In-Reply-To: <341479@nixpkgs.nixlore.dev>
References: <341479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341479#issuecomment-2350996522
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many of the setup hooks just "do something", but don't provide any config option. Is it really worth documenting those?

The important thing to document, imho, are the setup hooks with configuration options/flags, like `makeFlags`, `buildTarget` etc.
