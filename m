From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Tue, 06 Feb 2024 19:00:17 +0000
Message-ID: <263404.c1930572579@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#issuecomment-1930572579
X-GitHub-Login: filips123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On nixos your entire system is always built from the same nixpkgs source at a certain commit (usually refrenced by their release tags like `nixos-23.11` or `nixpkgs-unstable`), hence the packages will always be in sync.

Then, it seems fine to me. In the future, I will probably change a bit how `immutable-runtime`, which might require some small changes here, but for now it's fine.

> using firefox from `nixpkgs-unstable` and firefoxpwa from `nixos-23.11` could obviously lead to problems

What if firefoxpwa is from unstable and firefox is from stable? And if both are from unstable?

> Though this solution has some drawbacks, it seems to want to install the addon inside each web app!

It's probably better then to let users manually install the addon.
