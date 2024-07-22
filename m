From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add realmFiles option
Date: Mon, 22 Jul 2024 18:57:29 +0000
Message-ID: <273833.c2243616719@nixpkgs.nixlore.dev>
In-Reply-To: <273833@nixpkgs.nixlore.dev>
References: <273833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273833#issuecomment-2243616719
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this but the links also don't get removed during rebuild when using `systemd.tmpfiles`. I don't see how systemd would clean up links, except we set an age. However, I'm very fine with using `systemd.tmpfiles` anyway instead of installing the realm files.
