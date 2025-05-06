From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Tue, 06 May 2025 12:11:58 +0000
Message-ID: <403310.c2854345604@nixpkgs.nixlore.dev>
In-Reply-To: <403310@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#issuecomment-2854345604
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's just a matter of taste I suppose 😅 I wanted config file to look exactly as specified by the user without hidden magic underneath. Your change forces a new CryptoKadUDPKey every time the config changes, right? If that works, that's fine too :)

I changed my mind several times, I did as you but then I've realized that I'm not very confident that `CryptoKadUDPKey` is meant to be public so I've tried to leave it empty and `aMule` still works perfectly. It doesn't populate that value but works, I've briefly tried looking at the code but honestly I didn't understand.

> Sorry, I'm a bit surprised as I can't remember ever having anything to do with this, so I can't help.

Don't worry about that and thank you for answering!
