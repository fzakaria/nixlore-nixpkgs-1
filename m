From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openssh.authorizedKeysInHomedir breaks gitea SSH authentication
Date: Mon, 03 Jun 2024 14:36:47 +0000
Message-ID: <316851.c2145370582@nixpkgs.nixlore.dev>
In-Reply-To: <316851@nixpkgs.nixlore.dev>
References: <316851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316851#issuecomment-2145370582
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, in addition to the security problem, it sounds like doing it via AuthorizedKeysCommand makes things more fragile and can result in situations where you cannot fix certain gitea problems remotely because gitea broke SSH.
