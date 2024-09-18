From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: set default channel to auto
Date: Wed, 18 Sep 2024 10:06:30 +0000
Message-ID: <342573.c2358044349@nixpkgs.nixlore.dev>
In-Reply-To: <342573@nixpkgs.nixlore.dev>
References: <342573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342573#issuecomment-2358044349
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My router with mt7915e/mt7622 can do ACS on both interfaces.

My mt7921 (MPE-AX1800H) couldn't start AP-ENABLED mode with ACS enabled on 6.6.44-xanmod1, but hostapd gave a clear message that ACS was not working.
