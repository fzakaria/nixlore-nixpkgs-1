From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos-rebuild-ng: improve documentation
Date: Sun, 08 Dec 2024 12:20:02 +0000
Message-ID: <361750.c2525712018@nixpkgs.nixlore.dev>
In-Reply-To: <361750@nixpkgs.nixlore.dev>
References: <361750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361750#issuecomment-2525712018
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it the correct behavior? I am not sure that it was supposed to work on the legacy nixos-rebuild though.

AFAIK yes, this is also how `nixos-rebuild` works. It does seem to me that in your particular case it would be easier to just SSH to the remote instance and run `nixos-rebuild` there? But I understand that it would mean you need to have a copy of your config in the remote host and it is not always ideal or possible.

Anyway, can you open an issue? I think this particular use case needs more thinking before creating a possible sub-optimal workaround. Since `nixos-rebuild` seems to be the same I would like to avoid rushing for a solution.
