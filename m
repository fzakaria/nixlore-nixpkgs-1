From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Mon, 11 Nov 2024 20:43:59 +0000
Message-ID: <347651.c2468990476@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2468990476
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

launching Desktop Entry is "prettier" compared to binary, because `Name` and `Comment` keys are used to fill `Description` attribute of units. Otherwise, and unless Entry's  `Exec` contains some custom args, there is no difference
