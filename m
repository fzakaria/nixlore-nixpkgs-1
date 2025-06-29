From: "basnijholt" <basnijholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.4.0 -> 2.5.0
Date: Sun, 29 Jun 2025 18:05:25 +0000
Message-ID: <417413.c3016933001@nixpkgs.nixlore.dev>
In-Reply-To: <417413@nixpkgs.nixlore.dev>
References: <417413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417413#issuecomment-3016933001
X-GitHub-Login: basnijholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gshpychka, you are right to doubt. There was yet another bug (after https://github.com/NixOS/nixpkgs/pull/420794) however, I’m new to Nix and couldn’t figure it out 😅

I worked it around like this https://github.com/basnijholt/dotfiles/blob/a8e12f82c17ad5492df19dad2369e28497e8b00d/configs/nixos/configuration.nix#L9
