From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 26 Apr 2024 16:29:29 +0000
Message-ID: <306767.c2079714790@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2079714790
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am decidedly NOT a lawyer, but judging by the fact the repo contains reverse-engineered code that _still compiles to the original binary_, I think it would be easier to make the case that the repo contains the original developer's code and cannot be re-licensed under the MIT license by the reverse engineer. However, this is an upstream issue and for now we should follow what's written on the tin. Maybe add a generic unfree license in the mix of licenses?

Where I live, the strategy of saying that we were just blindly trusting a tier doesn't work. There's always this notion of due diligence. And this very conversation kills plausible deniability.

Even if only the author get sued and not me/NixOS, we'll still have to deal with removing all the artifacts from cache.nixos.org, just like with `yuzu`.

EDIT: you can't buy something that you know was obviously stolen, even if the seller tells you otherwise. ChatGPT tells me it works the same in the USA and basically all countries.
