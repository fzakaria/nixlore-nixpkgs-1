From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kdePackages: Frameworks 6.14 -> 6.15, Plasma 6.3.5 -> 6.4
Date: Tue, 10 Jun 2025 21:05:03 +0000
Message-ID: <407400.c2960579625@nixpkgs.nixlore.dev>
In-Reply-To: <407400@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400#issuecomment-2960579625
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's intentional. Why do you want this?

Because looking for a particular variable among the huge `env` output on nixos is a pain. There should be a better way to setup these vars without appending each package individually?
