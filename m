From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 21 May 2025 17:04:44 +0000
Message-ID: <406725.c2898649266@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2898649266
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to test the standalone package. It now works as expected. Users of the standalone package would need to run `sudo nordvpnd` somehow and then can connect to the vpn using `nordvpn c`. Using the `services.nordvpn` option is the preferred solution for nixos.
