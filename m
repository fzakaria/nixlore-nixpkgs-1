From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: Add upstream patch that suppresses some log messages
Date: Wed, 23 Jul 2025 14:36:05 +0000
Message-ID: <413125.r3047750737@nixpkgs.nixlore.dev>
In-Reply-To: <413125@nixpkgs.nixlore.dev>
References: <413125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413125#pullrequestreview-3047750737
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for making the PR. I think backporting is warranted considering the amount of noise wpa_supplicant is filling the syslog with. 

I tested with `nixosTests.wpa_supplicant` and checked on my machine that the `CTRL-EVENT-SIGNAL-CHANGE above=1` are gone.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
