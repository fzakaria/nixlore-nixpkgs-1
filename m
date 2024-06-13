From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new switch-to-configuration-ng: Failed to run user activation...
Date: Thu, 13 Jun 2024 14:11:50 +0000
Message-ID: <319529.c2165794424@nixpkgs.nixlore.dev>
In-Reply-To: <319529@nixpkgs.nixlore.dev>
References: <319529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319529#issuecomment-2165794424
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not immediately seeing where the program would have failed in such a way that it failed to produce some meaningful error message. With the username change, did your UID happen to change as well? Perhaps it could have failed [here](https://github.com/NixOS/nixpkgs/blob/0bbe0b8728ff5dce6debdd83726d0dd53d4a2d7a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L1666).
