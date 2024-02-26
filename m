From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellFull: 0.89.0 -> 0.90.1
Date: Mon, 26 Feb 2024 10:21:52 +0000
Message-ID: <286923.c1963775425@nixpkgs.nixlore.dev>
In-Reply-To: <286923@nixpkgs.nixlore.dev>
References: <286923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286923#issuecomment-1963775425
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thank you for the PR, in the description of the PR, it shows that this breaks 3 packages

nushellPlugins.formats

nushellPlugins.gstat

nushellPlugins.query



Everytime the shell is updated, the three plugins hash need to be updated. Ill try to have a look tonight if no one beats me to it.
