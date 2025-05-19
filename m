From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i18n: Add charset related settings
Date: Mon, 19 May 2025 09:16:07 +0000
Message-ID: <408307.c2890264369@nixpkgs.nixlore.dev>
In-Reply-To: <408307@nixpkgs.nixlore.dev>
References: <408307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408307#issuecomment-2890264369
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To clarify, my goal is to have multiple locales generated, even though I don't intend to use them by default. I mostly want to have them around for a few cases of legacy software that does manual string operations with certain assumptions about locale and charset. (i.e. I would be running individual scripts/binaries with e.g. `LANG=de_DE.ISO-8859-15 legacy-app` while keeping the default as UTF-8)

@jansol please share with us the full details of the locale settings you wish to set. I believe your usecase should be covered with the changes here - the `extraLocales` option should now allow you to install `de_DE/ISO-8859-1`, without putting it in `extraLocaleSettings`.
