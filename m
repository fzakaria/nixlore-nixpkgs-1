From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-whatsapp: upgrade default config to 0.11.0
Date: Thu, 30 Jan 2025 02:55:11 +0000
Message-ID: <350448.c2623406678@nixpkgs.nixlore.dev>
In-Reply-To: <350448@nixpkgs.nixlore.dev>
References: <350448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350448#issuecomment-2623406678
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also just wondering, why is `defaultConfig` necessary? It will automatically define the defaults if you just initialize settings with `{}`.

Was that not the case in the past?
