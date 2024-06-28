From: "cormacc" <cormacc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Mplab X IDE: init at 6.15
Date: Fri, 28 Jun 2024 20:39:18 +0000
Message-ID: <301317.c2197627290@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317#issuecomment-2197627290
X-GitHub-Login: cormacc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nyadiia  - finally got some time to poke at this a bit. Stole your draft packages and reworked them as an overlay here, for my own immediate gratification:
https://github.com/cormacc/nix-microchip

All the heavy lifting is your own work, but did implement the multiple-versions-in-one-folder thing for xc16, which might be useful to you.
