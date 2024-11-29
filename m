From: "wietsedv" <wietsedv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-whatsapp: upgrade default config to 0.11.0
Date: Fri, 29 Nov 2024 10:03:33 +0000
Message-ID: <350448.c2507474222@nixpkgs.nixlore.dev>
In-Reply-To: <350448@nixpkgs.nixlore.dev>
References: <350448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350448#issuecomment-2507474222
X-GitHub-Login: wietsedv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@frederictobiasc Someone else can pick this up. Sorry for abandoning this. We probably eventually want to get 100% consistency between all the mautrix bridge configurations, especially when they are all ported to the go megabridge backend. I did not want to deal with refactoring and potential breaking changes of other bridges so I just fixed it in my local config. I think all mautrix bridges except Telegram, Discord and Google Chat have already been ported to the megabridge backend.
