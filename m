From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Wed, 26 Jun 2024 09:40:16 +0000
Message-ID: <316431.c2191260098@nixpkgs.nixlore.dev>
In-Reply-To: <316431@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#issuecomment-2191260098
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vigress8 thank you for your review. I included the suggested changes (and fixed a small bug in the java wrapper).

With regards to the suggested update script as a side note: TigerJython is mature and not releasing frequently. I included the steps a human (me) or a script would need to do.

Do you assume scraping https://tigerjython.ch/en/products/download for version string and download link is stable enough to implement?

My current view is that the risk of failures in webscraping is higher than the effort of a yearly (before Autumn term) manual update.
