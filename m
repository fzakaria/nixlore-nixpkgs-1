From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nushell: nushellMsgPackz broken pipe
Date: Tue, 18 Feb 2025 01:07:17 +0000
Message-ID: <382152.c2664328879@nixpkgs.nixlore.dev>
In-Reply-To: <382152@nixpkgs.nixlore.dev>
References: <382152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382152#issuecomment-2664328879
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks more like an issue with the home-manager integration. There's probably a plugin is failing to register (https://github.com/nix-community/home-manager/blob/6c93eea85daddd0dc8d4a3a687473461f3122961/modules/programs/nushell.nix#L126)

If that's the case, try commenting them out and see if the issue persists.
