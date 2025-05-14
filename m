From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Wed, 14 May 2025 19:36:00 +0000
Message-ID: <407034.c2881343461@nixpkgs.nixlore.dev>
In-Reply-To: <407034@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#issuecomment-2881343461
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice ! A very few minor comments...

@drupol Thanks! I've made those changes and re-ran the unit tests. I forsee a future where we'll need to do a little more noodling around with symlinking the state directory to accommodate extra-custom setups (likewise with writing a passthru script for site upgrades), but I think this package is in a good state for simple, close-to-core websites. Once this is merged in, I intend to do a bit more work testing out installing modules/themes and other day-to-day tasks.
