From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: init at 1.5.4, nixos/immich-public-proxy: init module
Date: Wed, 11 Dec 2024 06:38:01 +0000
Message-ID: <362907.c2533759145@nixpkgs.nixlore.dev>
In-Reply-To: <362907@nixpkgs.nixlore.dev>
References: <362907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362907#issuecomment-2533759145
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should give people the option to configure IPP as in https://github.com/alangrainger/immich-public-proxy/tree/main?tab=readme-ov-file#additional-configuration.

IPP's config path seems to be hardcoded as [`../config.json`](https://github.com/alangrainger/immich-public-proxy/blob/e4d66a5cccf67bb9c3cf7939b39c4569ba064b35/app/src/functions.ts#L6). I'll see if upstream will take one more patch to allow setting that via `IPP_CONFIG`, then we can dump a freeform settings json and just pass that to the service envvar.

I'll push some changes to support a `settings` and include it in the module test in the next few days.
