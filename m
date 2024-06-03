From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openssh.authorizedKeysInHomedir breaks gitea SSH authentication
Date: Mon, 03 Jun 2024 14:19:59 +0000
Message-ID: <316851.c2145326907@nixpkgs.nixlore.dev>
In-Reply-To: <316851@nixpkgs.nixlore.dev>
References: <316851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316851#issuecomment-2145326907
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a reason to disable this?

Centralize and simplify SSH key management, and help prevent potentially insecure/compromised keys from being used. Isn't that the reason the option exists in the first place?

> using AuthorizedKeysCommand

Not sure if this is a good idea security-wise that all remote logins to the system invoke Gitea.
