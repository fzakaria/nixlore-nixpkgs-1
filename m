From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start on boot
Date: Sat, 28 Dec 2024 15:40:27 +0000
Message-ID: <368262.c2564364596@nixpkgs.nixlore.dev>
In-Reply-To: <368262@nixpkgs.nixlore.dev>
References: <368262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368262#issuecomment-2564364596
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you test #368791?

Done :slightly_smiling_face: 

> For me, Network Manager is something that should be started regardless of any other services.

I agree, NetworkManager should definitely be started regardless. This is what #368791 does.

@rnhmjoj when should a unit specify `wants` and `after` `network-online.target`? Should this be done for all services that require networking (e.g., sshd)?
