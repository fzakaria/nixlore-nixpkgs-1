From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: allow writing to the data directory
Date: Fri, 14 Jun 2024 09:47:56 +0000
Message-ID: <309969.c2167664892@nixpkgs.nixlore.dev>
In-Reply-To: <309969@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969#issuecomment-2167664892
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I don't know how `DynamicUser = true;` works when `User` is set to a pre-existing user 🤔 -- that's why I'd suggested it being a downstream user configuration thing through `mkForce` instead.

In this case, systemd will simply make use of the existing user. A user will not be dynamically created. See the documentation for the option in the PR description.
