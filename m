From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: do not default to sqlite
Date: Wed, 13 Nov 2024 10:43:39 +0000
Message-ID: <355606.c2473150214@nixpkgs.nixlore.dev>
In-Reply-To: <355606@nixpkgs.nixlore.dev>
References: <355606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355606#issuecomment-2473150214
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already an option to create the DBs locally.

The reason I created this issue is to spread awareness and to discuss which DB to recommend instead. I'm not 100% certain it should be postgres because upstream's recommendations appear to favour mysql/mariadb.

We should also ensure that the default values offer a good user experience:

1. Document the fact that a DB must be provided in the enable option
2. Ensure that the eval errors tell you the right things if you don't
