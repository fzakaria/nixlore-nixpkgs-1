From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Tue, 07 May 2024 23:15:54 +0000
Message-ID: <291705.c2099460772@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-2099460772
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any objections to merging?

Well, I bumped to the brand new 0.4.27.
It broke a few packages (equinox, blackjax...).
I am working on those, for instance by making issues upstream.

However, I have no objection of merging this now.
My opinion is  that we can deal with the minor failures later.
