From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Sun, 27 Apr 2025 01:14:39 +0000
Message-ID: <350065.c2832852224@nixpkgs.nixlore.dev>
In-Reply-To: <350065@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#issuecomment-2832852224
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only thought is potentially adding an option for a service that will sync the local cache with the [Shoko XML cache](https://docs.shokoanime.com/shoko-server/understanding-anidb-ban#utilize-the-xml-cache) ensuring it runs on launch and on a `systemd` timer, to help prevent AniDB bans for those of us with large (11 TiB in my case) collections.
