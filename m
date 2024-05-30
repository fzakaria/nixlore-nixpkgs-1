From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Thu, 30 May 2024 21:20:23 +0000
Message-ID: <309025.c2140882876@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2140882876
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _If_ we wanted to go forward with this change, we could warn on the current default value for two releases (12 months), and then make the switch in 25.11.

Id prefer if the default is changed to `null` which triggers the warning. The user must explicitly set it to `true` or `false` to silence the warning.

I think also many system administrators would like the option to enable it per user.
