From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 29 May 2025 07:17:26 +0000
Message-ID: <411958.c2918540147@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-2918540147
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to packaging the beta version, actually even in favor. I'm just not sure how to name the attribute. Should we use `postgresql_18` already? Or should we use something like `postgresql_18_beta`? Or maybe a generic `postgresql_beta`, which will be kept fresh?

In terms of dealing with removed attributes etc., I think `postgresql_18` makes the most sense.

WDYT @ma27?
