From: "diogox" <diogox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Thu, 24 Oct 2024 10:28:12 +0000
Message-ID: <347222.c2434896797@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2434896797
X-GitHub-Login: diogox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone who uses nix-darwin, I can say it's very unlikely someone will use the nixpkgs version of firefox/zen, as GUI applications installed through nix don't show up on Spotlight.

Most of us just use the [homebrew module](https://github.com/LnL7/nix-darwin/blob/master/modules/homebrew.nix) and install GUI apps from brew's packages.
