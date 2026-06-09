From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP on network bridges
Date: Tue, 09 Jun 2026 14:29:58 +0000
Message-ID: <355450.c4660806841@nixpkgs.nixlore.dev>
In-Reply-To: <355450@nixpkgs.nixlore.dev>
References: <355450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355450#issuecomment-4660806841
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about making systemd-network the default (or NetworkManager if preferred) and simply getting rid of the old scripts nobody dares to touch? Maybe set this as a goal for the next stable release in 6 months or so...

Edit: I actually mean that quite seriously. There should be enough CI and tests to get an impression of what would happen if someone simply deleted these files. And there's enough AI out there to fix everything popping up. I mean, I can try that - if there's actually enough people willing to review and merge that change in the end.
