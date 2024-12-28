From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: fix dbus service location
Date: Sat, 28 Dec 2024 19:45:43 +0000
Message-ID: <368873.c2564416608@nixpkgs.nixlore.dev>
In-Reply-To: <368873@nixpkgs.nixlore.dev>
References: <368873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368873#issuecomment-2564416608
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed a little this logic. Probably it will be solved in the next bump.

I didn't know one could pass a variable to override a value in pkg-config tho

https://github.com/nextcloud/desktop/blob/ef1d2a34cc0bbc6e5c7631648c89c6665c9e6fc0/shell_integration/libcloudproviders/CMakeLists.txt#L3
