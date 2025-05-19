From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i18n: Add charset related settings
Date: Mon, 19 May 2025 07:54:11 +0000
Message-ID: <408307.c2889994153@nixpkgs.nixlore.dev>
In-Reply-To: <408307@nixpkgs.nixlore.dev>
References: <408307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408307#issuecomment-2889994153
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation definitely an improvement, but I'm not convinced of this approach.

To clarify, my goal is to have multiple locales generated, even though I don't intend to use them by default. I mostly want to have them around for a few cases of legacy software that does manual string operations with certain assumptions about locale and charset. (i.e. I would be running individual scripts/binaries with e.g. `LANG=de_DE.ISO-8859-15 legacy-app` while keeping the default as UTF-8)
