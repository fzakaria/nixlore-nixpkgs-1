From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Wed, 29 May 2024 12:46:31 +0000
Message-ID: <309025.c2137330590@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2137330590
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _If_ we wanted to go forward with this change, we could warn on the current default value for two releases (12 months), and then make the switch in 25.11.

Or fix the issue preventing the default to depend on `stateVersion`, presumably.
