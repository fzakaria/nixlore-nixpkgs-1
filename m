From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: added nvidiaLegacy driver version 470 to available options in nixos manual
Date: Mon, 25 Mar 2024 16:02:17 +0000
Message-ID: <290231.c2018354115@nixpkgs.nixlore.dev>
In-Reply-To: <290231@nixpkgs.nixlore.dev>
References: <290231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290231#issuecomment-2018354115
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand this PR: were you actually able to enable the legacy nvidia drivers using `nvidiaLegacy470`? From what I understand, this option should cause an error to be thrown since https://github.com/NixOS/nixpkgs/pull/99323 (2020), and even *that* was removed in https://github.com/NixOS/nixpkgs/pull/244060 so now it does nothing.

I'm proposing to update the docs in https://github.com/NixOS/nixpkgs/pull/298956
