From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Sun, 14 Dec 2025 17:50:19 +0000
Message-ID: <403310.c3651753909@nixpkgs.nixlore.dev>
In-Reply-To: <403310@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#issuecomment-3651753909
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`defaultSettings` is not necessary anymore! Not sure if the boolean to integer nix utility is good idea, or however if it's worth the complexity it would introduce.

> A test would also be good, but I understand if implementing it turns out to be difficult.

I've tried writing a test mocking an eD2k server with a python script (with the help of Claude) in order to make 2 hosts share a file but at the end I quit, it looks complex to do. Apparently the eD2k servers commonly used are closed source (had no idea), there is an open implementation but it's abandoned and I don't think it's worth to be packaged.

Using the `Kademlia` network is also very challenging.
