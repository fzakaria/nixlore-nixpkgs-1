From: "mdietrich16" <mdietrich16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM astronaut theme does not work (not qt6 compatible?)
Date: Sun, 22 Sep 2024 18:25:43 +0000
Message-ID: <343702.c2366904353@nixpkgs.nixlore.dev>
In-Reply-To: <343702@nixpkgs.nixlore.dev>
References: <343702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343702#issuecomment-2366904353
X-GitHub-Login: mdietrich16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, those additions (well, prepend `with pkgs; ` to the `extraPackages` braces) totally fixed it! Thanks for the quick response.
Can you give me a quick hint how I can change the background image for the theme?
