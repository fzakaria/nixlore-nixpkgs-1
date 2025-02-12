From: "thomasschafer" <thomasschafer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scooter: init at 0.1.1
Date: Wed, 12 Feb 2025 08:51:04 +0000
Message-ID: <356310.c2653026653@nixpkgs.nixlore.dev>
In-Reply-To: <356310@nixpkgs.nixlore.dev>
References: <356310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356310#issuecomment-2653026653
X-GitHub-Login: thomasschafer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @felixzieger, this is really helpful!

I'm struggling to work out what could be causing this failure, as tests are running fine for me both locally and in CI on Ubuntu, Windows and macOS, so I'm trying to work out how to reproduce this locally - would my best bet be to run nixpkgs-update in a nix container/VM (given that I use macOS locally)?
