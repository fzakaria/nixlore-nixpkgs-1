From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-datetime: 24.5.1 -> 25.4.0
Date: Mon, 28 Apr 2025 21:05:59 +0000
Message-ID: <399030.c2836646696@nixpkgs.nixlore.dev>
In-Reply-To: <399030@nixpkgs.nixlore.dev>
References: <399030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399030#issuecomment-2836646696
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaryn Do you plan to continue working on this?

`nixosTests.ayatana-indicators` (should now be run as part of `ayatana-indicator-datetime.passthru.tests`) is failing because, with Lomiri features enabled, the indicator name is `lomiri-indicator-datetime` and it's not intended to be run via the regular ayatana target anymore.

So at least the information in `ayatana-indicator-datetime.passthru.ayatana-indicators` needs to be adjusted accordingly - though I'd still *really* like to see the things from https://github.com/NixOS/nixpkgs/pull/399030#issuecomment-2809668456 getting implemented.
