From: "small-angel" <small-angel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service configuration for keyd is missing CAP_SETGID
Date: Tue, 25 Jun 2024 09:04:51 +0000
Message-ID: <290161.c2188369628@nixpkgs.nixlore.dev>
In-Reply-To: <290161@nixpkgs.nixlore.dev>
References: <290161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290161#issuecomment-2188369628
X-GitHub-Login: small-angel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran into this while setting up nixos and so on, surprised that the keyd group doesnt exist from `keyd.enable=true`. is that part intentional? i feel like all of it should be setup just from the one flag, since i dont think keyd is as useful without `keyd-application-mapper`
