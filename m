From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.2.6
Date: Wed, 13 Nov 2024 18:22:51 +0000
Message-ID: <353814.c2474404776@nixpkgs.nixlore.dev>
In-Reply-To: <353814@nixpkgs.nixlore.dev>
References: <353814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353814#issuecomment-2474404776
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KiaraGrouwstra In your log you see the following error: `Error: EACCES: permission denied, open '/var/dirty.db'`
It's expected: Etherpad cannot write into /var/ as it is owned by root, not by your user.
