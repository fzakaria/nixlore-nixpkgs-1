From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Mon, 23 Sep 2024 19:28:35 +0000
Message-ID: <344025.c2369182945@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-2369182945
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do that, we should just set `kde-pim.addons.enable` in the Plasma module, as we already do for `kde-pim.enable`. It's better than cursed contextual defaults.
