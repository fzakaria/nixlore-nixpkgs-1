From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mercury-browser-bin: init at 122.0.2
Date: Sat, 27 Jan 2024 22:43:43 +0000
Message-ID: <261805.c1913356727@nixpkgs.nixlore.dev>
In-Reply-To: <261805@nixpkgs.nixlore.dev>
References: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805#issuecomment-1913356727
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right now `programs.firefox` in nixpkgs [configures a few files](https://github.com/NixOS/nixpkgs/blob/592047fc9e4f7b74a4dc85d1b9f5243dfe4899e3/nixos/modules/programs/firefox.nix#L271-L282) like `firefox/policies/policies.json` and `firefox-autoconfig.js`, while home-manager similarly exposes some `programs.firefox` options. i wonder what it might take to have those apply to mercury as well.

edit: those seem not to automatically apply to mercury-browser yet from what i can see
