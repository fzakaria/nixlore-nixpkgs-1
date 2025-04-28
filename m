From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Mon, 28 Apr 2025 15:44:11 +0000
Message-ID: <356477.c2835688383@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2835688383
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the module system merged your addition with the default aggregated list (try `lib.mkForce [ "en_IL/UTF-8" ]` instead). Quite convenient actually, but now the documentation needs to be changed.

(this was my original suggestion, in fact: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2832713794 - I was just a bit confused about the priority system, so I suggested a more convoluted way)
